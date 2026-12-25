mod appinfo;
mod art;
mod vdf;

use std::{
    collections::{HashMap, HashSet},
    env, fs,
    path::{Path, PathBuf},
};

use anyhow::{Context, Result, ensure};
use model::{Art, Image, Install, StoreId, normalize_folder};
use vdf::Node;

use super::{
    command::{Ask, Command, passed, plain},
    found,
    registry::{CURRENT_USER, LOCAL_MACHINE, View, value},
    store::{Store, store},
};

pub const STORE: Store = store!("steam", "STEAM");
const FULLY_INSTALLED: u32 = 4;
const CLIENT: &str = "steam.exe";
// Serves plain and hashed asset paths alike; the older cloudflare host 404s for hashed ones.
const ASSETS: &str = "https://shared.steamstatic.com/store_item_assets/steam/apps";
// Icons are not under `ASSETS`.
const ICONS: &str = "https://cdn.cloudflare.steamstatic.com/steamcommunity/public/images/apps";

/// The app's wide library art on Steam's CDN, at its plain path: newer apps keep theirs under a hashed folder only.
pub fn hero(app: u32) -> String {
    format!("{ASSETS}/{app}/library_hero.jpg")
}

pub fn apps(locations: &[(String, PathBuf)]) -> Vec<Install> {
    // Under Proton the registry may point to a stub client in the prefix.
    let proton = env::var("STEAM_COMPAT_CLIENT_INSTALL_PATH").ok().map(|p| from_unix(&p));
    let defaults = ["ProgramFiles(x86)", "ProgramFiles"].into_iter().filter_map(env::var_os).map(|dir| PathBuf::from(dir).join("Steam"));
    let exe = value(CURRENT_USER, KEY, "SteamExe", View::Wow64).map(PathBuf::from);
    let extra =
        [exe.and_then(|exe| exe.parent().map(Path::to_owned)), value(LOCAL_MACHINE, KEY, "InstallPath", View::Wow64).map(PathBuf::from)];
    let candidates =
        proton.into_iter().chain(registered_dirs()).chain(extra.into_iter().flatten()).chain(defaults).chain([PathBuf::from(r"C:\Steam")]);
    let mut seen = HashSet::new();
    let roots: Vec<_> = candidates.filter(|p| p.is_absolute() && seen.insert(normalize_folder(p)) && p.is_dir()).collect();
    let launched = env::var("STEAM_COMPAT_LIBRARY_PATHS").unwrap_or_default();
    scan(&roots, locations, &launched)
}

fn scan(roots: &[PathBuf], locations: &[(String, PathBuf)], launched: &str) -> Vec<Install> {
    // Reserve each client's own library before adding shared ones.
    let mut seen: HashSet<_> = roots.iter().map(|root| normalize_folder(root)).collect();
    let mut library = |path: &PathBuf| path.is_absolute() && seen.insert(normalize_folder(path));
    let mut groups = Vec::new();
    for root in roots {
        let mut installs = manifests(root);
        for path in listed(root).into_iter().filter(&mut library) {
            installs.extend(manifests(&path));
        }
        groups.push(installs);
    }
    let hints = locations.iter().filter_map(|(key, path)| library_hint(key, path));
    let extra = compat_libraries(launched).chain(hints).filter(library).flat_map(|path| manifests(&path));
    let Some(first) = groups.first_mut() else { return once(extra) };
    first.extend(extra);
    for (root, installs) in roots.iter().zip(&mut groups) {
        describe(root, installs);
    }
    once(groups.into_iter().flatten())
}

/// One library may be listed by two paths: Proton mounts the running game's as `S:`, next to `Z:`. The first stays, the
/// other's folder counts as its own.
fn once(found: impl Iterator<Item = Install>) -> Vec<Install> {
    let mut first = HashMap::new();
    let mut installs = Vec::<Install>::new();
    for install in found {
        let had = install.origin.store_id().map(|id| *first.entry(id.clone()).or_insert(installs.len()));
        match had.and_then(|at| installs.get_mut(at)).filter(|had| same_folder(&had.location, &install.location)) {
            Some(had) => had.alternates.push(install.location),
            None => installs.push(install),
        }
    }
    installs
}

/// Whether both paths lead to one folder, through a link or a Wine drive: its own times tell.
fn same_folder(a: &Path, b: &Path) -> bool {
    let times = |dir| fs::metadata(dir).and_then(|dir| Ok((dir.created()?, dir.modified()?))).ok();
    times(a).is_some_and(|a| times(b) == Some(a))
}

// A stale uninstall entry is only a hint: the library must still have its own manifests.
fn library_hint(key: &str, path: &Path) -> Option<PathBuf> {
    key.strip_prefix("Steam App ")?.parse::<u32>().ok()?;
    let common = path.parent()?;
    let apps = common.parent()?;
    if !common.file_name()?.eq_ignore_ascii_case("common") || !apps.file_name()?.eq_ignore_ascii_case("steamapps") {
        return None;
    }
    Some(apps.parent()?.to_owned())
}

fn describe(root: &Path, installs: &mut [Install]) {
    if installs.is_empty() {
        return;
    }
    let app = |install: &Install| install.origin.store_id().and_then(StoreId::steam_app);
    let ids = installs.iter().filter_map(app).collect::<HashSet<_>>();
    let described = appinfo::describe(root, &ids);
    log::debug!("steam: metadata for {}/{} apps in {}", described.len(), ids.len(), root.display());
    for install in installs {
        let Some(app) = app(install) else { continue };
        let about = described.get(&app);
        if let Some(about) = about {
            (install.kind, install.exe) = (about.kind, about.exe.clone());
            install.anti_cheat.clone_from(&about.anti_cheat);
        }
        install.art = pictures(root, app, about.map_or(&art::Assets::default(), |about| &about.assets));
    }
}

/// The app's pictures: Steam's own file in its `librarycache` when it is there, else the CDN's.
fn pictures(root: &Path, app: u32, assets: &art::Assets) -> Art {
    let cache = root.join("appcache").join("librarycache").join(app.to_string());
    let image = |name: &str, url: String| {
        let file = cache.join(name);
        if file.is_file() { Image::File(file) } else { Image::Url(url) }
    };
    let asset = |path: &Option<String>| path.as_deref().map(|path| image(path, format!("{ASSETS}/{app}/{path}")));
    let cover = match asset(&assets.capsule) {
        file @ Some(Image::File(_)) => file,
        remote => cached_cover(&cache).or(remote),
    };
    Art {
        cover,
        hero: asset(&assets.hero),
        icon: assets.icon.as_deref().map(|hash| image(&format!("{hash}.jpg"), format!("{ICONS}/{app}/{hash}.jpg"))),
    }
}

// If the app record is unavailable, look only in this app's cache and its immediate hash folders.
fn cached_cover(cache: &Path) -> Option<Image> {
    for name in ["library_600x900.jpg", "library_capsule.jpg"] {
        let path = cache.join(name);
        if path.is_file() {
            return Some(Image::File(path));
        }
    }
    fs::read_dir(cache).ok()?.flatten().find_map(|entry| {
        let name = entry.file_name();
        let hash = name.to_str()?;
        if hash.len() != 40 || !hash.bytes().all(|b| b.is_ascii_hexdigit()) || !entry.file_type().ok()?.is_dir() {
            return None;
        }
        let path = entry.path().join("library_capsule.jpg");
        path.is_file().then_some(Image::File(path))
    })
}

const KEY: &str = r"Software\Valve\Steam";

fn registered_dirs() -> impl Iterator<Item = PathBuf> {
    [value(LOCAL_MACHINE, KEY, "InstallPath", View::Wow32), value(CURRENT_USER, KEY, "SteamPath", View::Wow64)]
        .into_iter()
        .flatten()
        .map(PathBuf::from)
        .filter(|p| p.is_absolute())
}

/// Steam's folder from its registry entries, when `steam.exe` is there.
pub(crate) fn launcher() -> Option<PathBuf> {
    registered_dirs().find(|p| p.join(CLIENT).is_file())
}

pub fn command(ask: &Ask, launcher: Option<PathBuf>) -> Result<Option<Command>> {
    // The id comes from a remote catalog: only a number reaches the URI.
    let app = ask.id.steam_app().with_context(|| format!("unexpected Steam app id '{}'", ask.id.id()))?;
    // The launch option without anti-cheat, when Steam lists one, wins over the trainer's arguments.
    if let Some(kind) = launcher.as_deref().and_then(|steam| appinfo::anti_cheat_off(steam, app)) {
        return Ok(Some(Command::uri(format!("steam://launch/{app}/{kind}"))));
    }
    Ok(match ask.arguments {
        None => Some(Command::uri(format!("steam://rungameid/{app}"))),
        Some(arguments) if arguments.starts_with(['-', '/']) => {
            let arguments = passed(arguments)?;
            launcher.map(|dir| Command::launcher(dir, CLIENT, format!("-applaunch {app} {arguments}")))
        }
        // Else they go in Steam's route as a launch type: only a plain word does.
        Some(kind) => {
            ensure!(plain(kind, b""), "unexpected Steam start arguments");
            Some(Command::uri(format!("steam://launch/{app}/{kind}")))
        }
    })
}

pub fn page(app: u32) -> String {
    format!("steam://nav/games/details/{app}")
}

/// A Linux path as Wine sees it, under its `Z:` drive; a Windows path stays.
fn from_unix(path: &str) -> PathBuf {
    match path.strip_prefix('/') {
        Some(rest) => PathBuf::from(format!(r"Z:\{}", rest.replace('/', r"\"))),
        None => PathBuf::from(path),
    }
}

/// Either copy may list a library the other is missing.
fn listed(root: &Path) -> Vec<PathBuf> {
    let mut paths = Vec::new();
    for rel in [r"steamapps\libraryfolders.vdf", r"config\libraryfolders.vdf"] {
        let path = root.join(rel);
        let Ok(text) = fs::read_to_string(&path) else { continue };
        let file = vdf::parse(&text);
        let Some(folders) = file.as_ref().and_then(|file| file.get("libraryfolders")) else {
            log::debug!("steam: invalid {}", path.display());
            continue;
        };
        for (key, folder) in folders.entries() {
            if key.parse::<u32>().is_err() {
                continue;
            }
            let path = match folder {
                Node::Str(path) => Some(path.as_str()),
                Node::Map(_) => folder.str("path"),
            };
            paths.extend(path.map(from_unix));
        }
    }
    paths
}

/// `STEAM_COMPAT_LIBRARY_PATHS`: the `steamapps` of the libraries of the game Steam launched, set even when its files do
/// not list them.
fn compat_libraries(list: &str) -> impl Iterator<Item = PathBuf> {
    list.split(':').filter(|path| !path.is_empty()).map(|path| from_unix(path.strip_suffix("/steamapps").unwrap_or(path)))
}

fn manifests(lib: &Path) -> Vec<Install> {
    let apps = lib.join("steamapps");
    let Ok(dir) = fs::read_dir(&apps) else {
        log::debug!("steam: cannot read {}", apps.display());
        return Vec::new();
    };
    let mut installs = Vec::new();
    let mut count = 0;
    for entry in dir.flatten() {
        let name = entry.file_name().to_string_lossy().to_ascii_lowercase();
        let Some(id) = name.strip_prefix("appmanifest_").and_then(|name| name.strip_suffix(".acf")).and_then(|id| id.parse().ok()) else {
            continue;
        };
        count += 1;
        installs.extend(manifest(&apps, &entry.path(), id));
    }
    log::debug!("steam: {} installed of {count} manifests in {}", installs.len(), apps.display());
    installs
}

fn manifest(apps: &Path, file: &Path, id: u32) -> Option<Install> {
    let root = vdf::parse(&fs::read_to_string(file).ok()?)?;
    let state = root.get("AppState")?;
    let flags: u32 = state.str("StateFlags")?.trim().parse().ok()?;
    if flags & FULLY_INSTALLED == 0 {
        return None;
    }
    if id == 0 || state.str("appid").is_some_and(|app| app.trim().parse() != Ok(id)) {
        return None;
    }
    // `installdir` is usually relative to steamapps\common; join keeps an absolute one.
    let dir = state.str("installdir")?.trim();
    if dir.is_empty() || (!Path::new(dir).is_absolute() && super::inside(dir).is_none()) {
        return None;
    }
    let install = found(&format!("steam:{id}"), apps.join("common").join(dir))?;
    Some(Install { label: state.str("name").filter(|name| !name.is_empty()).map(str::to_owned), ..install })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_game_starts_through_its_option_without_anti_cheat() {
        let steam = appinfo::tests::steam_folder("start", 976730, &[("0", "Play without EAC", Some("option1"))]);
        let id = StoreId::parse("steam:976730").unwrap();
        let ask = Ask { id: &id, location: Path::new(""), app: None, arguments: Some("-dx11") };
        let target = command(&ask, Some(steam.clone())).unwrap().unwrap().target;
        assert_eq!(target, "steam://launch/976730/option1", "over the trainer's arguments");
        fs::remove_dir_all(&steam).unwrap();
    }

    #[test]
    fn a_linux_path_goes_under_the_z_drive() {
        assert_eq!(from_unix("/var/home/me/.steam"), PathBuf::from(r"Z:\var\home\me\.steam"));
        assert_eq!(from_unix(r"D:\Games\Steam"), PathBuf::from(r"D:\Games\Steam"));
    }

    #[test]
    fn the_libraries_steam_launched_with_are_read_as_z_drive_paths() {
        let libs: Vec<_> = compat_libraries("/run/media/me/Games/steamapps::/home/me/.local/share/Steam").collect();
        assert_eq!(libs, [PathBuf::from(r"Z:\run\media\me\Games"), PathBuf::from(r"Z:\home\me\.local\share\Steam")]);
        assert_eq!(compat_libraries("").count(), 0);
    }

    #[test]
    fn art_is_the_cached_file_when_there_and_else_the_cdn() {
        let root = std::env::temp_dir().join(format!("impulse-steam-art-{}", std::process::id()));
        let _ = fs::remove_dir_all(&root);
        let cache = root.join("appcache").join("librarycache").join("5");
        fs::create_dir_all(&cache).unwrap();
        fs::write(cache.join("library_600x900.jpg"), []).unwrap();
        let assets = art::Assets {
            capsule: Some("library_600x900.jpg".into()),
            hero: Some("abc123/library_hero.jpg".into()),
            icon: Some("8dbc".into()),
        };
        let made = pictures(&root, 5, &assets);
        assert_eq!(pictures(&root, 5, &art::Assets::default()).cover, made.cover);
        let updated = art::Assets { capsule: Some("new/library_capsule.jpg".into()), ..Default::default() };
        assert_eq!(pictures(&root, 5, &updated).cover, made.cover);
        let hashed = cache.with_file_name("6").join("a".repeat(40));
        fs::create_dir_all(&hashed).unwrap();
        let capsule = hashed.join("library_capsule.jpg");
        fs::write(&capsule, []).unwrap();
        assert_eq!(pictures(&root, 6, &art::Assets::default()).cover, Some(Image::File(capsule)));
        fs::remove_dir_all(&root).unwrap();
        assert_eq!(made.cover, Some(Image::File(cache.join("library_600x900.jpg"))));
        assert_eq!(made.hero, Some(Image::Url(format!("{ASSETS}/5/abc123/library_hero.jpg"))));
        assert_eq!(made.icon, Some(Image::Url(format!("{ICONS}/5/8dbc.jpg"))));
    }

    fn write_manifest(lib: &Path, id: u32, flags: u32) -> PathBuf {
        let apps = lib.join("steamapps");
        let game = apps.join("common").join(format!("Game{id}"));
        fs::create_dir_all(&game).unwrap();
        let acf = format!(r#""AppState" {{ "StateFlags" "{flags}" "installdir" "Game{id}" }}"#);
        fs::write(apps.join(format!("appmanifest_{id}.acf")), acf).unwrap();
        game
    }

    #[test]
    fn both_library_lists_and_registry_hints_supplement_the_clients_without_duplicates() {
        let root = env::temp_dir().join(format!("impulse-steam-libs-{}", std::process::id()));
        let second = root.join("second");
        let third = root.join("third");
        let hint = write_manifest(&third, 30, 4);
        let also = write_manifest(&second, 20, 6);
        write_manifest(&root, 10, 4);
        write_manifest(&root, 99, 2);
        fs::create_dir_all(root.join("config")).unwrap();
        fs::write(root.join(r"steamapps\libraryfolders.vdf"), r#""libraryfolders" {}"#).unwrap();
        let vdf =
            format!("\u{feff}\"LibraryFolders\" {{ \"1\" {{ \"path\" \"{}\" }} }}", second.display().to_string().replace('\\', "\\\\"));
        fs::write(root.join(r"config\libraryfolders.vdf"), vdf).unwrap();
        let hints = [("Steam App 20".into(), also), ("Steam App 30".into(), hint)];
        let installs = scan(std::slice::from_ref(&root), &hints, "");
        assert_eq!(
            installs.iter().map(|i| i.origin.store_id().unwrap().as_str()).collect::<Vec<_>>(),
            ["steam:10", "steam:20", "steam:30"]
        );
        assert_eq!(scan(&[], &hints, "").len(), 2);
        fs::remove_dir_all(root).unwrap();
    }

    #[test]
    fn a_library_listed_by_two_paths_is_read_once_and_a_copy_of_an_app_stays() {
        let base = env::temp_dir().join(format!("impulse-steam-drives-{}", std::process::id()));
        let (steam, drive, stub, copy) = (base.join("steam"), base.join("drive"), base.join("stub"), base.join("copy"));
        let game = write_manifest(&steam, 1, 4);
        let copied = write_manifest(&copy, 1, 4);
        crate::tests::junction(&drive, &steam);
        fs::create_dir_all(stub.join("steamapps")).unwrap();
        let [drive_path, copy_path] = [&drive, &copy].map(|path| path.display().to_string().replace('\\', r"\\"));
        let list = format!(r#""LibraryFolders" {{ "0" {{ "path" "{drive_path}" }} "1" {{ "path" "{copy_path}" }} }}"#);
        fs::write(stub.join(r"steamapps\libraryfolders.vdf"), list).unwrap();
        let installs = scan(&[steam, stub], &[], "");
        let folders: Vec<_> = installs.iter().map(|install| (&install.location, install.alternates.as_slice())).collect();
        assert_eq!(folders, [(&game, &[drive.join(r"steamapps\common\Game1")][..]), (&copied, &[])]);
        fs::remove_dir_all(&base).unwrap();
    }

    #[test]
    fn a_second_client_uses_its_own_metadata_even_if_the_first_root_still_exists() {
        let first = env::temp_dir().join(format!("impulse-steam-first-{}", std::process::id()));
        fs::create_dir_all(&first).unwrap();
        use appinfo::tests::{cache, text, tree};
        let tool = tree(vec![("common", tree(vec![("type", text("Tool"))]))]);
        let second = cache("second", vec![(42, tool)]);
        write_manifest(&second, 42, 4);
        fs::create_dir_all(first.join("steamapps")).unwrap();
        let path = second.display().to_string().replace('\\', "\\\\");
        fs::write(first.join(r"steamapps\libraryfolders.vdf"), format!(r#""libraryfolders" {{ "2" "{path}" }}"#)).unwrap();
        let installs = scan(&[first.clone(), second.clone()], &[], "");
        assert_eq!(installs.len(), 1);
        assert_eq!(installs[0].kind, model::AppKind::Extra);
        fs::remove_dir_all(first).unwrap();
        fs::remove_dir_all(second).unwrap();
    }
}
