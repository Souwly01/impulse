use std::{
    env, fs,
    path::{Component, Path, PathBuf, Prefix},
};

use aes::cipher::{BlockDecryptMut, KeyIvInit, block_padding::Pkcs7};
use anyhow::Result;
use model::{Image, Install, normalize_folder};
use serde_json::Value;

use super::{
    command::{Ask, Command},
    found,
    registry::{self, LOCAL_MACHINE, UNINSTALL, View},
    store::{Store, store},
};

pub const STORE: Store = store!("rockstar", "ROCKSTAR");
const LAUNCHER: &str = "Launcher.exe";

/// The Rockstar Games Launcher's folder from its registry entry, when its launcher is there.
pub fn launcher() -> Option<PathBuf> {
    let dir = PathBuf::from(registry::value(LOCAL_MACHINE, r"SOFTWARE\Rockstar Games\Launcher", "InstallFolder", View::Wow32)?);
    dir.join(LAUNCHER).is_file().then_some(dir)
}

pub fn command(ask: &Ask, launcher: Option<PathBuf>) -> Result<Option<Command>> {
    let id = ask.plain_id(b"_")?;
    Ok(launcher.map(|dir| Command::launcher(dir, LAUNCHER, format!("-minmodeApp={id}"))))
}

pub fn apps() -> Vec<Install> {
    let Some(data) = env::var_os("ProgramData") else {
        return Vec::new();
    };
    let path = PathBuf::from(data).join(r"Rockstar Games\Launcher\titles.dat");
    let Some(titles) = fs::read(path).ok().and_then(|raw| decrypt(&raw)) else {
        return Vec::new();
    };
    let Ok(Value::Object(file)) = serde_json::from_slice::<Value>(&titles) else {
        return Vec::new();
    };
    let Some(Value::Array(list)) = file.get("tl") else {
        return Vec::new();
    };
    let mut installs: Vec<(&str, Install)> = list
        .iter()
        .filter_map(|title| {
            let id = title["ti"].as_str().filter(|id| *id != "launcher")?;
            let location = title["il"].as_str().filter(|l| !l.is_empty())?;
            title["if"].as_i64().filter(|flags| *flags != 0)?;
            Some((id, found(&format!("rockstar:{id}"), location.into())?))
        })
        .collect();
    if !installs.is_empty() {
        let icons = display_icons();
        for (id, install) in &mut installs {
            // A stale entry in one registry view gives way to a usable one in the other.
            let mut own = icons.iter().filter(|(title, _)| title == id);
            install.art.icon = own.find_map(|(_, raw)| icon_file(raw, &install.location)).map(Image::File);
        }
    }
    installs.into_iter().map(|(_, install)| install).collect()
}

/// Each uninstall entry of a Rockstar title: its title id and `DisplayIcon`, the 32-bit view first (blocking).
fn display_icons() -> Vec<(String, String)> {
    let views = [View::Wow32, View::Wow64].into_iter().flat_map(|view| registry::children(LOCAL_MACHINE, UNINSTALL, view));
    views
        .filter_map(|(_, key)| {
            let title = registry::string(&key, "UninstallString").and_then(|raw| title_id(&raw).map(str::to_owned));
            title.zip(registry::string(&key, "DisplayIcon"))
        })
        .collect()
}

/// The title id of an uninstall string: what follows its last `uninstall=`, when `Launcher.exe` or `uninstall.exe`
/// comes before it (Playnite's `(Launcher|uninstall)\.exe.+uninstall=(.+)$`, ASCII case apart).
fn title_id(uninstall: &str) -> Option<&str> {
    let lower = uninstall.to_ascii_lowercase();
    let key = lower.rfind("uninstall=")?;
    let exe = ["launcher.exe", "uninstall.exe"].into_iter().filter_map(|name| Some(lower.find(name)? + name.len())).min()?;
    // At least one character between the executable and the key.
    let id = uninstall[key + "uninstall=".len()..].trim();
    (exe < key && !id.is_empty()).then_some(id)
}

/// The file a `DisplayIcon` names, when it is a local absolute path inside `location`. A `,0` suffix is cut; another
/// icon index picks an icon inside a file, which is no image to show.
fn icon_file(raw: &str, location: &Path) -> Option<PathBuf> {
    let raw = raw.trim_matches(|c: char| c == ' ' || c == '"');
    let path = match raw.rsplit_once(',') {
        Some((path, index)) if index.parse::<i32>().is_ok() => (index.parse::<i32>() == Ok(0)).then_some(path)?,
        _ => raw,
    };
    let icon = PathBuf::from(path.trim_matches(|c: char| c == ' ' || c == '"'));
    let mut parts = icon.components();
    let local = matches!(parts.next(), Some(Component::Prefix(prefix)) if matches!(prefix.kind(), Prefix::Disk(_)))
        && matches!(parts.next(), Some(Component::RootDir));
    let plain = icon.components().all(|part| !matches!(part, Component::ParentDir | Component::CurDir));
    let folder = normalize_folder(location);
    let inside = icon.parent()?.ancestors().any(|parent| normalize_folder(parent) == folder);
    (local && plain && inside && icon.is_file()).then_some(icon)
}

// AES-256-CBC with an all-zero key; the first 16 bytes are the IV.
fn decrypt(raw: &[u8]) -> Option<Vec<u8>> {
    let (iv, data) = raw.split_at_checked(16)?;
    cbc::Decryptor::<aes::Aes256>::new_from_slices(&[0; 32], iv).ok()?.decrypt_padded_vec_mut::<Pkcs7>(data).ok()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_title_id_follows_the_launcher_or_uninstaller_and_runs_to_the_end() {
        let id = |text| title_id(text);
        assert_eq!(id(r#""C:\Games\GTAV\uninstall.exe" -uninstall=gtav"#), Some("gtav"));
        assert_eq!(id(r#""C:\Rockstar Games\Launcher\LAUNCHER.EXE" -Uninstall=gta5 "#), Some("gta5"));
        assert_eq!(id(r"C:\x\Launcher.exe /a uninstall=a uninstall=b c"), Some("b c"));
        for other in [
            "",
            r"C:\x\uninstall.exe",
            r"C:\x\uninstall.exe uninstall=",
            r"C:\x\uninstall.exeuninstall=gtav",
            r"uninstall=gtav C:\x\uninstall.exe",
            r"C:\x\setup.exe -uninstall=gtav",
        ] {
            assert_eq!(id(other), None, "{other}");
        }
    }

    #[test]
    fn a_display_icon_is_a_local_file_inside_the_install_with_no_other_index_than_zero() {
        let base = env::temp_dir().join(format!("impulse-rockstar-{}", std::process::id()));
        let location = base.join("Game");
        fs::create_dir_all(location.join("bin")).unwrap();
        fs::create_dir_all(&base).unwrap();
        for file in [location.join("bin").join("game.exe"), base.join("outside.exe")] {
            fs::write(file, []).unwrap();
        }
        let icon = |raw: String| icon_file(&raw, &location);
        let inside = location.join("bin").join("game.exe");
        let text = inside.display().to_string();
        assert_eq!(icon(format!(" \"{text}\" ")), Some(inside.clone()));
        assert_eq!(icon(format!("{text},0")), Some(inside.clone()));
        assert_eq!(icon(text.to_uppercase()), Some(PathBuf::from(text.to_uppercase())).filter(|p| p.is_file()));
        for bad in [format!("{text},1"), format!("{text},-3"), format!("{},0", base.join("outside.exe").display())] {
            assert_eq!(icon(bad.clone()), None, "{bad}");
        }
        for bad in [r"bin\game.exe", r"\server\share\Game\game.exe", r"C:game.exe", ""] {
            assert_eq!(icon_file(bad, Path::new(r"C:\")), None, "{bad}");
        }
        assert_eq!(icon(location.join("bin").join("..").join("bin").join("game.exe").display().to_string()), None);
        assert_eq!(icon(location.join("bin").join("missing.exe").display().to_string()), None);
        fs::remove_dir_all(&base).unwrap();
    }
}
