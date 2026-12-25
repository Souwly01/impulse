use std::path::PathBuf;

use model::{Game, Install};

use super::{
    found,
    store::{Store, store},
};

pub const STORE: Store = store!("origin", "EA");

// EA's installer leaves `__Installer\installerdata.xml` in every game it installs.
pub(crate) fn install_folders(locations: &[(String, PathBuf)]) -> Vec<PathBuf> {
    let mut seen = std::collections::HashSet::new();
    locations
        .iter()
        .map(|(_, dir)| dir)
        .filter(|dir| dir.join(r"__Installer\installerdata.xml").is_file() && seen.insert(model::normalize_folder(dir)))
        .cloned()
        .collect()
}

/// EA app games in `folders`. Its local records carry no offer ids the catalog knows,
/// so a game is recognised by its `exe` inside an EA install folder.
pub fn apps(games: &[Game], folders: &[PathBuf]) -> Vec<Install> {
    // The installer's own files are in every EA install: they name no game.
    let installer = |exe: &str| exe.split(['\\', '/']).next().is_some_and(|head| head.eq_ignore_ascii_case("__Installer"));
    let games: Vec<(&str, &str)> = games
        .iter()
        .filter_map(|game| {
            let id = game.store_ids.iter().find(|id| id.store().eq_ignore_ascii_case("origin"))?;
            Some((id.as_str(), game.exe.as_deref().filter(|exe| !installer(exe))?))
        })
        .collect();
    folders
        .iter()
        .flat_map(|dir| games.iter().filter(|(_, exe)| dir.join(exe).is_file()).filter_map(|(id, _)| found(id, dir.clone())))
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn matches_origin_games_by_version_path() {
        let game = |store_id: &str, exe: &str| crate::tests::game(store_id, Some(exe), &[store_id]);
        let games = [
            game("Origin:Origin.OFR.50.0000001", r"bin\game.exe"),
            game("steam:1", r"bin\game.exe"),
            game("origin:Origin.OFR.50.0000003", "other.exe"),
            game("origin:DR:4", r"__installer\directx\redist\DSETUP.dll"),
        ];
        let dir = std::env::temp_dir().join(format!("impulse-ea-{}", std::process::id()));
        std::fs::create_dir_all(dir.join("bin")).unwrap();
        std::fs::create_dir_all(dir.join(r"__Installer\directx\redist")).unwrap();
        std::fs::write(dir.join(r"bin\game.exe"), b"").unwrap();
        std::fs::write(dir.join(r"__Installer\directx\redist\DSETUP.dll"), b"").unwrap();
        let found = apps(&games, std::slice::from_ref(&dir));
        std::fs::remove_dir_all(&dir).unwrap();
        let ids: Vec<_> = found.iter().filter_map(|a| Some(a.origin.store_id()?.as_str())).collect();
        assert_eq!(ids, ["Origin:Origin.OFR.50.0000001"], "the installer's DirectX names no game");
    }
}
