use std::{
    collections::HashSet,
    env, fs,
    path::{Path, PathBuf},
};

use anyhow::Result;
use model::{AppKind, Install, StoreId, normalize_folder};
use serde_json::Value;

use super::{
    command::{Ask, Command},
    found, inside, percent,
    registry::{LOCAL_MACHINE, View, value},
    store::{Store, store},
    ubisoft,
};

pub const STORE: Store = store!("epic", "EPIC");

pub fn apps() -> Vec<Install> {
    let registered = |view| value(LOCAL_MACHINE, r"SOFTWARE\Epic Games\EpicGamesLauncher", "AppDataPath", view).map(PathBuf::from);
    let data = env::var_os("ProgramData").map(PathBuf::from);
    let default = data.as_ref().map(|dir| dir.join(r"Epic\EpicGamesLauncher\Data"));
    let dirs = [registered(View::Wow32), registered(View::Wow64), default].into_iter().flatten();
    let installed = data.map(|dir| dir.join(r"Epic\UnrealEngineLauncher\LauncherInstalled.dat"));
    read(dirs, installed.as_deref(), ubisoft::location)
}

fn read(dirs: impl IntoIterator<Item = PathBuf>, installed: Option<&Path>, uplay: impl Fn(&str) -> Option<PathBuf>) -> Vec<Install> {
    let mut seen = HashSet::new();
    let mut covered = HashSet::new();
    let mut claimed = HashSet::new();
    let mut installs = Vec::new();
    for dir in dirs.into_iter().filter(|dir| dir.is_absolute() && seen.insert(normalize_folder(dir))) {
        let dir = dir.join("Manifests");
        let Ok(entries) = fs::read_dir(&dir) else { continue };
        let mut files: Vec<_> =
            entries.flatten().map(|e| e.path()).filter(|p| p.extension().is_some_and(|x| x.eq_ignore_ascii_case("item"))).collect();
        files.sort();
        let before = installs.len();
        for path in &files {
            let Some(item) = json(path) else { continue };
            let location = Path::new(text(&item, "InstallLocation"));
            // A rejected DLC can share the missing base game's folder.
            if let Some(install) = manifest(&item, location, &uplay) {
                covered.insert(normalize_folder(location));
                covered.insert(normalize_folder(&install.location));
                installs.push(install);
            } else {
                claimed.insert((normalize_folder(location), text(&item, "AppName").to_ascii_lowercase()));
            }
        }
        log::debug!("epic: {} installs of {} manifests in {}", installs.len() - before, files.len(), dir.display());
    }
    // Prefer the copy that identifies the game and its full ID, then the one with a start icon.
    installs.sort_by_key(|i| (i.kind != AppKind::Game, i.aliases.is_empty(), i.exe.is_none()));
    if let Some(list) = installed.and_then(json) {
        for entry in list["InstallationList"].as_array().into_iter().flatten() {
            let dir = Path::new(text(entry, "InstallLocation"));
            let (app, namespace, id) = (text(entry, "AppName"), text(entry, "NamespaceId"), text(entry, "ItemId"));
            if [app, namespace, id].contains(&"") || namespace.eq_ignore_ascii_case("ue") || !dir.is_absolute() {
                continue;
            }
            // This list mixes games, tools and add-ons. Only a catalog match makes a row.
            let path = normalize_folder(dir);
            if !covered.contains(&path) && !claimed.contains(&(path, app.to_ascii_lowercase())) && dir.join(".egstore").is_dir() {
                installs.extend(install(app, namespace, id, dir.to_owned()));
            }
        }
    }
    let mut ids = HashSet::new();
    installs.retain(|install| ids.insert((install.origin.store_id().cloned(), normalize_folder(&install.location))));
    installs
}

fn json(path: &Path) -> Option<Value> {
    let bytes = fs::read(path).ok()?;
    serde_json::from_slice(bytes.strip_prefix(b"\xEF\xBB\xBF").unwrap_or(&bytes)).ok()
}

fn text<'a>(record: &'a Value, key: &str) -> &'a str {
    record[key].as_str().map_or("", str::trim)
}

fn install(app: &str, namespace: &str, id: &str, location: PathBuf) -> Option<Install> {
    let short = format!("epic:{app}");
    let mut install = if namespace.is_empty() || id.is_empty() {
        found(&short, location)?
    } else {
        let mut full = found(&format!("epic:{namespace}:{id}:{app}"), location)?;
        full.aliases.push(StoreId::parse(&short)?);
        full
    };
    install.kind = AppKind::Extra;
    Some(install)
}

fn manifest(item: &Value, location: &Path, uplay: &impl Fn(&str) -> Option<PathBuf>) -> Option<Install> {
    let app = text(item, "AppName");
    let main = text(item, "MainGameAppName");
    if app.is_empty()
        || !location.is_absolute()
        || item["bIsIncompleteInstall"] == true
        || (!main.is_empty() && !main.eq_ignore_ascii_case(app))
    {
        return None;
    }
    let categories = || item["AppCategories"].as_array().into_iter().flatten().filter_map(Value::as_str);
    let listed = |name: &str| categories().any(|category| category.eq_ignore_ascii_case(name));
    if listed("dlc") || listed("addons") {
        return None;
    }
    let redirected = redirect(item, uplay);
    let exe = if redirected.is_some() { None } else { inside(text(item, "LaunchExecutable")) };
    let location = redirected.unwrap_or_else(|| location.to_owned());
    let mut install = install(app, text(item, "CatalogNamespace"), text(item, "CatalogItemId"), location)?;
    let start = || exe.as_ref().is_some_and(|exe| install.location.join(exe).is_file());
    if listed("games") || (categories().next().is_none() && (!main.is_empty() || start())) {
        install.kind = AppKind::Game;
    }
    install.label = Some(text(item, "DisplayName")).filter(|name| !name.is_empty()).map(str::to_owned);
    install.exe = exe;
    Some(install)
}

// Ubisoft games sold on Epic install through Ubisoft Connect, which owns the real folder.
fn redirect(item: &Value, uplay: &impl Fn(&str) -> Option<PathBuf>) -> Option<PathBuf> {
    if !text(item, "LaunchExecutable").eq_ignore_ascii_case("uplaylaunch.exe") {
        return None;
    }
    let command = text(item, "LaunchCommand").to_ascii_lowercase();
    let id = command.split_once("-uplayid=")?.1;
    let id: String = id.chars().take_while(char::is_ascii_digit).collect();
    uplay(&id)
}

pub fn command(ask: &Ask, _: Option<PathBuf>) -> Result<Option<Command>> {
    Ok(Some(Command::uri(format!("com.epicgames.launcher://apps/{}?action=launch&silent=true", percent(ask.id.id())))))
}

#[cfg(test)]
mod tests;
