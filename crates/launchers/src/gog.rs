use std::path::{Path, PathBuf};

use anyhow::{Context, Result, ensure};
use model::{AppKind, Art, Image, Install};

use super::{
    command::{Ask, Command},
    found, inside, percent,
    registry::{self, LOCAL_MACHINE, View},
    store::{Store, store},
};

pub const STORE: Store = store!("gog", "GOG");
/// The route of a game's page in Galaxy.
pub const PAGE: &str = "goggalaxy://openGameView/";
const CLIENT: &str = "GalaxyClient.exe";

fn valid_id(id: &str) -> bool {
    !id.is_empty() && id.bytes().all(|b| b.is_ascii_digit())
}

/// GOG Galaxy's folder from its registry entry, when its client is there.
pub fn launcher() -> Option<PathBuf> {
    let dir = PathBuf::from(registry::value(LOCAL_MACHINE, r"SOFTWARE\GOG.com\GalaxyClient\paths", "client", View::Wow32)?);
    dir.join(CLIENT).is_file().then_some(dir)
}

pub fn command(ask: &Ask, launcher: Option<PathBuf>) -> Result<Option<Command>> {
    let id = ask.id.id();
    ensure!(valid_id(id), "unexpected gog id '{id}'");
    let folder = ask.location.to_str().filter(|folder| !folder.contains(['"', '\0'])).context("unexpected GOG folder")?;
    // A backslash before the closing quote would escape it.
    let folder = folder.trim_end_matches('\\');
    Ok(launcher.map(|dir| Command::launcher(dir, CLIENT, format!(r#"/command=runGame /gameId={id} /path="{folder}""#))))
}

pub fn page(id: &str) -> Option<String> {
    valid_id(id).then(|| format!("{PAGE}{id}"))
}

/// The site's search: a game's web page is by a slug only GOG knows. Without a language the site drops the query.
pub fn search(name: &str) -> String {
    format!("https://www.gog.com/en/games?query={}", percent(name))
}

fn relative_exe(location: &Path, raw: &str) -> Option<String> {
    let path = Path::new(raw.trim_matches('"'));
    if !path.is_absolute() {
        return inside(path.to_str()?);
    }
    let root = path.ancestors().find(|dir| super::same_path(dir, location))?;
    inside(path.strip_prefix(root).ok()?.to_str()?)
}

// Uninstalls can leave both a registry entry and a folder of saves. Older installers only name the executable.
fn installed(location: &Path, id: u64, exe: Option<&str>) -> bool {
    location.is_absolute()
        && (location.join(format!("goggame-{id}.info")).is_file() || exe.is_some_and(|exe| super::present(&location.join(exe))))
}

// Galaxy and offline installers both register here, so the Galaxy client is not required.
pub fn apps() -> Vec<Install> {
    registry::children(LOCAL_MACHINE, r"SOFTWARE\GOG.com\Games", View::Wow32)
        .into_iter()
        .filter_map(|(name, key)| {
            let id: u64 = registry::string(&key, "gameID").unwrap_or(name).parse().ok()?;
            let location = PathBuf::from(registry::string(&key, "path")?);
            let exe = registry::string(&key, "exe").and_then(|exe| relative_exe(&location, &exe));
            if !installed(&location, id, exe.as_deref()) {
                log::debug!("gog:{id}: no install marker or game executable in {}", location.display());
                return None;
            }
            // A DLC names the game it belongs to.
            let dlc = registry::string(&key, "dependsOn").is_some();
            let icon = location.join(format!("goggame-{id}.ico"));
            Some(Install {
                label: registry::string(&key, "gameName"),
                kind: if dlc { AppKind::Extra } else { AppKind::Game },
                exe,
                art: Art { icon: icon.is_file().then_some(Image::File(icon)), ..Art::default() },
                ..found(&format!("gog:{id}"), location)?
            })
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use std::{env, fs};

    use super::*;

    #[test]
    fn an_install_needs_its_own_marker_or_executable_not_just_leftover_saves() {
        let dir = env::temp_dir().join(format!("impulse-gog-{}", std::process::id()));
        fs::create_dir_all(dir.join("saves")).unwrap();
        fs::write(dir.join("goggame-42.info"), b"{}").unwrap();
        assert!(installed(&dir, 42, None));
        assert!(!installed(&dir, 43, Some("game.exe")));
        fs::write(dir.join("game.exe"), []).unwrap();
        let exe = relative_exe(&dir, &format!(r#""{}\game.exe""#, dir.display().to_string().to_uppercase()));
        assert!(installed(&dir, 43, exe.as_deref()));
        assert_eq!(relative_exe(&dir, "game.exe"), exe);
        assert_eq!(relative_exe(&dir, r"..\other.exe"), None);
        fs::remove_dir_all(dir).unwrap();
    }
}
