//! The game's process: find it, check what may enter it, load a DLL into it and start an export.
//! No handle crosses this boundary, so it can later run as a helper inside a Proton prefix.

mod elevated;
mod event;
mod exit;
mod family;
mod handle;
mod image;
mod inject;
mod nearby;
mod pause;
mod process;
mod trust;
mod unhook;
mod watch;
mod windows;

use anyhow::Result;
use model::Process;

pub use elevated::{elevated, needs_elevation};
pub use event::signaled;
pub use exit::{Exit, exit};
pub use family::{Family, start};
pub use image::{Image, Program};
pub use nearby::{Nearby, nearby};
pub use pause::{idle, resume, suspend};
pub use process::{all, end, of, settled, wait, wait_pinned, x64};
pub use trust::check as signed;
pub use watch::{Watch, watch};
pub use windows::windows;

/// Compatibility opt-ins `load_with` applies to the target after its checks and before the image maps.
#[derive(Clone, Copy, Debug, Default, Eq, PartialEq)]
pub struct LoadOptions {
    /// Wine's `crypt32` lacks certificate property 107 (SHA-256 of the encoded certificate), which a signature
    /// check asks: answer it in the target. Does nothing on Windows or where Wine has it.
    pub cert_sha256: bool,
    /// A packed game's garbled import tables fault a DLL that walks them, which hangs the game: hide them from it.
    pub garbled_imports: bool,
}

/// Whether this process runs under Wine (Proton): its ntdll exports `wine_get_version`.
pub fn wine() -> bool {
    static WINE: std::sync::OnceLock<bool> = std::sync::OnceLock::new();
    // SAFETY: both names are NUL-terminated and ntdll is always loaded.
    *WINE.get_or_init(|| unsafe {
        windows_sys::Win32::System::LibraryLoader::GetProcAddress(
            windows_sys::Win32::System::LibraryLoader::GetModuleHandleA(c"ntdll.dll".as_ptr().cast()),
            c"wine_get_version".as_ptr().cast(),
        )
        .is_some()
    })
}

/// Starts `export` with a pointer to a copy of `arg` left in the target (the thread reads it after this returns);
/// returns once the thread runs, the DLL mapped for good. `target` is checked against the opened process so a reused
/// pid never gets the DLL; a denial by a game run as administrator while we are not is `Elevation`.
pub fn load(target: &Process, image: &Image, export: &str, arg: &[u8]) -> Result<()> {
    load_with(target, image, export, arg, LoadOptions::default())
}

/// `load` with compatibility opt-ins, applied after the checks and before the image maps.
pub fn load_with(target: &Process, image: &Image, export: &str, arg: &[u8], options: LoadOptions) -> Result<()> {
    let start = inject::export(image.path(), export)?;
    let process = inject::open(target.pid).map_err(|denied| elevated::denied(target, denied))?;
    inject::load_in(&process, target, image, start, arg, options)
}

/// `load` without an export: for a DLL whose `DllMain` does the work.
pub fn map(target: &Process, image: &Image) -> Result<()> {
    let process = inject::open(target.pid).map_err(|denied| elevated::denied(target, denied))?;
    inject::map_in(&process, target, image)
}
