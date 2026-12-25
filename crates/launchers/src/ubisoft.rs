mod art;

use std::path::PathBuf;

use anyhow::{Context, Result};
use base64::{Engine, engine::general_purpose::STANDARD};
use model::Install;

use super::{
    command::{Ask, Command},
    found,
    registry::{self, Key, LOCAL_MACHINE, UNINSTALL, View},
    store::{Store, store},
};

pub const STORE: Store = store!("uplay", "UBISOFT");
const INSTALLS: &str = r"SOFTWARE\Ubisoft\Launcher\Installs";
const LAUNCHER: &str = "UbisoftGameLauncher.exe";

/// Ubisoft Connect's folder, when its game launcher is there.
pub fn launcher() -> Option<PathBuf> {
    let dir = PathBuf::from(registry::value(LOCAL_MACHINE, r"SOFTWARE\Ubisoft\Launcher", "InstallDir", View::Wow32)?);
    dir.join(LAUNCHER).is_file().then_some(dir)
}

pub fn command(ask: &Ask, launcher: Option<PathBuf>) -> Result<Option<Command>> {
    let id = ask.plain_id(b"")?;
    let encoded = match ask.arguments {
        // Like JS `btoa`: a byte per character, Latin-1 only.
        Some(arguments) => {
            let bytes: Option<Vec<u8>> = arguments.chars().map(|c| u8::try_from(c).ok()).collect();
            format!(" -upc_arguments {}", STANDARD.encode(bytes.context("unexpected Ubisoft start arguments")?))
        }
        None => String::new(),
    };
    Ok(launcher.map(|dir| Command::launcher(dir, LAUNCHER, format!("-upc_uplay_id {id}{encoded}"))))
}

pub fn apps() -> Vec<Install> {
    let mut installs: Vec<(u32, Install)> = registry::children(LOCAL_MACHINE, INSTALLS, View::Wow32)
        .into_iter()
        .filter_map(|(id, key)| {
            let location = install_dir(&id, &key)?;
            // Its install record has no name; its uninstall entry does.
            let label = registry::value_any(LOCAL_MACHINE, &format!(r"{UNINSTALL}\Uplay Install {id}"), "DisplayName");
            Some((id.parse().ok()?, Install { label, ..found(&format!("uplay:{id}"), location)? }))
        })
        .collect();
    if !installs.is_empty() {
        let ids: Vec<u32> = installs.iter().map(|(id, _)| *id).collect();
        let mut art = art::read(&ids);
        for (id, install) in &mut installs {
            install.art = art.remove(id).unwrap_or_default();
        }
    }
    installs.into_iter().map(|(_, install)| install).collect()
}

pub fn location(id: &str) -> Option<PathBuf> {
    let key = registry::open(LOCAL_MACHINE, &format!(r"{INSTALLS}\{id}"), View::Wow32)?;
    install_dir(id, &key)
}

// Uninstalled games keep their key; `uplay_install.state` marks a real install.
fn install_dir(id: &str, key: &Key) -> Option<PathBuf> {
    id.parse::<u32>().ok()?;
    let dir = PathBuf::from(registry::string(key, "InstallDir")?.replace('/', "\\"));
    dir.join("uplay_install.state").is_file().then_some(dir)
}
