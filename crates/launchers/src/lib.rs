//! Installed games, found through each launcher's own records.

mod anti_cheat;
mod command;
mod custom;
mod ea;
mod epic;
mod gog;
mod registry;
mod rockstar;
mod shortcut;
mod standalone;
mod start;
mod steam;
mod store;
mod ubisoft;
mod version;
mod xbox;

use std::{
    borrow::Cow,
    cmp::Reverse,
    collections::HashMap,
    fs, io,
    path::{Component, Path, PathBuf},
    time::Instant,
};

use model::{Game, Image, Install, Match, Origin, Ref, StoreId};

pub use custom::{edition, install, owners};
pub use shortcut::shortcut;
pub use start::start;
pub use steam::hero as steam_hero;
pub use store::{Store, page, store_icon, store_links, store_name};

/// What the launchers record (`discover`).
struct Discovery {
    installs: Vec<Install>,
    /// Kept for a catalog's probe: one snapshot, so a family is either discovered or probed.
    packages: xbox::Packages,
    ea_folders: Vec<PathBuf>,
    epic_listed: Vec<Install>,
}

/// Every app the launchers record, with no catalog (blocking: registry and file reads).
fn discover() -> Discovery {
    let packages = xbox::Packages::read();
    let locations = timed("uninstall locations", registry::install_locations);
    // An unclassified Epic entry must not take another launcher's folder without a catalog match.
    let (epic, epic_listed) = timed("epic", epic::apps).into_iter().partition(|install| install.kind == model::AppKind::Game);
    let installs = [
        timed("steam", || steam::apps(&locations)),
        epic,
        timed("gog", gog::apps),
        timed("ubisoft", ubisoft::apps),
        timed("xbox", || packages.apps(|_, gaming| gaming)),
        timed("rockstar", rockstar::apps),
    ];
    let installs = installs.into_iter().flatten().filter(installed).collect();
    let ea_folders = timed("ea folders", || ea::install_folders(&locations));
    Discovery { installs, packages, ea_folders, epic_listed }
}

// Uninstall records and manifests can outlive the folder.
fn installed(install: &Install) -> bool {
    let folder = |dir: &Path| dir.is_absolute() && exists(dir, fs::Metadata::is_dir);
    let present = folder(&install.location) || install.alternates.iter().any(|dir| folder(dir));
    if !present {
        log::debug!("{:?}: missing install folder {}", install.origin, install.location.display());
    }
    present
}

/// Installs that need a catalog record: non-Gaming Services packages, EA, standalone and unclassified Epic apps.
fn probe(found: &Discovery, games: &[Game], by_store_id: &ByStoreId) -> Vec<Install> {
    let listed = |id: &str| by_store_id.contains_key(store_key(id).as_ref());
    let probed = [
        timed("xbox, listed", || found.packages.apps(|id, gaming| !gaming && listed(id))),
        timed("ea", || ea::apps(games, &found.ea_folders)),
        timed("standalone", || standalone::apps(games)),
        timed("epic, listed", || found.epic_listed.iter().filter(|app| store_ids(app).any(|id| listed(id.as_str()))).cloned().collect()),
    ];
    probed.into_iter().flatten().filter(installed).collect()
}

fn store_ids(install: &Install) -> impl Iterator<Item = &StoreId> {
    install.origin.store_id().into_iter().chain(&install.aliases)
}

/// A launcher's install of `id` at `location`, a game until told otherwise; `None` for an id with no store.
fn found(id: &str, location: PathBuf) -> Option<Install> {
    Some(Install::new(Origin::Launcher(StoreId::parse(id)?), location))
}

/// A launcher's start executable as a path inside the install: relative, never a step up, never a URI (Steam's
/// `steam://open/tools` reads as a plain folder name).
fn inside(exe: &str) -> Option<String> {
    let exe = exe.trim().replace('/', "\\");
    let exe = exe.trim_start_matches(r".\");
    let inner = Path::new(exe).components().all(|part| matches!(part, Component::Normal(_)));
    (!exe.is_empty() && !exe.contains(':') && inner).then(|| exe.to_owned())
}

/// `text` as a part of a link.
fn percent(text: &str) -> String {
    text.bytes()
        .map(|b| if b.is_ascii_alphanumeric() || b"-._~".contains(&b) { char::from(b).to_string() } else { format!("%{b:02X}") })
        .collect()
}

/// A name as compared: its words of letters and digits, in lower case.
fn words(name: &str) -> Vec<String> {
    name.split(|c: char| !c.is_alphanumeric()).filter(|word| !word.is_empty()).map(str::to_lowercase).collect()
}

/// Whether `record` is one install with `game` under `store_id`: it lists the store id and has the same version file.
pub fn same_install(record: &Game, game: &Game, store_id: &StoreId) -> bool {
    record.store_ids.iter().any(|id| id.as_str().eq_ignore_ascii_case(store_id.as_str())) && same_version_file(record, game)
}

/// The remaining check for `same_install` when both records came from the same store ID bucket.
pub fn same_version_file(record: &Game, game: &Game) -> bool {
    record.exe.as_deref().zip(game.exe.as_deref()).is_some_and(|(a, b)| a.eq_ignore_ascii_case(b))
}

/// Whether two records of a title are different games of one install: a store id in common, but each its own version file
/// and edition. Stores name different files of one game too, and so do builds of it the source does not tell apart.
pub fn apart(a: &Game, b: &Game) -> bool {
    let files = a.exe.as_deref().zip(b.exe.as_deref());
    let shared = || a.store_ids.iter().any(|id| b.store_ids.iter().any(|other| id.as_str().eq_ignore_ascii_case(other.as_str())));
    a.id.source() == b.id.source()
        && a.title_id == b.title_id
        && a.edition != b.edition
        && files.is_some_and(|(a, b)| !same_path(Path::new(a), Path::new(b)))
        && shared()
}

/// An install, with the catalog's records it is: the first is the one shown; none when no record names it.
#[derive(Clone, Debug)]
pub struct Found {
    pub install: Install,
    pub matches: Vec<Match>,
}

/// Every launcher's installs, with the records of `games` each is (blocking: registry and file reads).
pub fn scan(games: &[Game]) -> Vec<Found> {
    let by_store_id = index_by_store_id(games);
    let found = discover();
    let probed = probe(&found, games, &by_store_id);
    let builds = Instant::now();
    let out = launched(games, &by_store_id, &found.installs, &probed);
    log::debug!("builds: {} installs read in {:?}", out.len(), builds.elapsed());
    out
}

/// One launcher install per record: of its store ids found, the one it lists first. An install whose record's version
/// file gives no build is none: the game is gone or no longer the one the record describes; a package's file that is
/// there but refuses reading is one, its build unknown. A record gives way to one with its version file that the
/// launcher names. Installs at one location are one: the first launcher's, so its id stays, with the others' folders; a
/// record another launcher there recorded starts through that one (`Match::via`). A `probed` one, there only for a
/// catalog, is one only with a record.
fn launched(games: &[Game], by_store_id: &ByStoreId, discovered: &[Install], probed: &[Install]) -> Vec<Found> {
    let installs: Vec<&Install> = discovered.iter().chain(probed).collect();
    let mut best = best(&installs, by_store_id);
    let mut first_at = HashMap::new();
    let lead: Vec<usize> = installs
        .iter()
        .enumerate()
        .map(|(at, install)| *first_at.entry(model::normalize_folder(&install.location)).or_insert(at))
        .collect();
    // Same location, same game: the lead keeps its own art and takes what is missing from the others.
    let mut donors: Vec<Vec<&Install>> = installs.iter().map(|_| Vec::new()).collect();
    for (at, &lead) in lead.iter().enumerate().filter(|&(at, &lead)| lead != at) {
        donors[lead].push(installs[at]);
    }
    let mut matches: Vec<Vec<(&Game, Match)>> = installs.iter().map(|_| Vec::new()).collect();
    for game in games {
        if let Some(Best { at, mut matched, .. }) = best.remove(&game.id) {
            let own = installs[lead[at]].origin.store_id();
            matched.via = installs[at].origin.store_id().filter(|&id| Some(id) != own && start::starts(id.store())).cloned();
            matches[lead[at]].push((game, matched));
        }
    }
    let shown = |at: usize, matches: &[(&Game, Match)]| !matches.is_empty() || (at < discovered.len() && lead[at] == at);
    let started = Instant::now();
    let out: Vec<Found> = installs
        .iter()
        .zip(matches)
        .enumerate()
        .filter(|(at, (_, matches))| shown(*at, matches))
        .map(|(at, (install, matches))| {
            let exes: Vec<&str> = matches.iter().filter_map(|(game, _)| game.exe.as_deref()).collect();
            Found { install: settled(joined(install, &donors[at]), &exes), matches: ranked(matches) }
        })
        .collect();
    log::debug!("final paths and anti-cheat: {} installs read in {:?}", out.len(), started.elapsed());
    out
}

/// The install a record matches best.
struct Best {
    // The place of the install's store id among the record's own.
    rank: usize,
    // Which install.
    at: usize,
    matched: Match,
}

fn best<'a>(installs: &[&Install], by_store_id: &ByStoreId<'a>) -> HashMap<&'a Ref, Best> {
    let mut best = HashMap::<&Ref, Best>::new();
    for (at, install) in installs.iter().enumerate() {
        // The launcher's own name for the game: which of the records sharing its store id it is.
        let label = install.label.as_deref().map(words).unwrap_or_default();
        let names = |game: &Game| !label.is_empty() && words(&game.name) == label;
        for id in store_ids(install) {
            let editions = by_store_id.get(store_key(id.as_str()).as_ref()).map_or(&[][..], Vec::as_slice);
            // A collection's games share a store id too: only a record with the same files gives way.
            let renamed = |game: &Game| !names(game) && editions.iter().any(|other| names(other) && same_install(other, game, id));
            for game in editions.iter().filter(|game| !renamed(game)) {
                let rank = game.store_ids.iter().position(|own| own.as_str().eq_ignore_ascii_case(id.as_str())).unwrap_or(usize::MAX);
                if best.get(&game.id).is_some_and(|had| had.rank <= rank) {
                    continue;
                }
                let matched = matched(game, install);
                // A record naming no version file stays: another release of its title may have the trainer.
                let protected = || id.store() == "uwp" && game.exe.as_deref().is_some_and(|exe| present(&install.location.join(exe)));
                if matched.build.is_some() || game.exe.is_none() || protected() {
                    best.insert(&game.id, Best { rank, at, matched });
                } else {
                    log::debug!("{} {id} @ {}: no build of its version file", game.id, install.location.display());
                }
            }
        }
    }
    best
}

/// `install` with the art and folders it lacks, from the others at its location.
fn joined(install: &Install, others: &[&Install]) -> Install {
    let mut install = install.clone();
    for other in others {
        install.art.fill(&other.art);
        for folder in &other.alternates {
            if !install.alternates.iter().any(|had| same_path(had, folder)) {
                install.alternates.push(folder.clone());
            }
        }
    }
    install
}

/// An install's records, the shown one first.
fn ranked(mut matches: Vec<(&Game, Match)>) -> Vec<Match> {
    rank(&mut matches);
    matches.into_iter().map(|(_, matched)| matched).collect()
}

/// Best first: the one whose trainer knows the build, else one with a trainer; of several, one not retired, then the
/// newest, else the first in the catalog.
fn rank<'a>(matches: &mut [(&'a Game, Match)]) {
    let rank = |(game, matched): &(&'a Game, Match)| {
        let offer = game.trainer.as_ref();
        let known =
            offer.zip(matched.build).is_some_and(|(offer, build)| offer.builds.as_ref().is_some_and(|builds| builds.contains(&build)));
        Reverse((known, offer.map(|offer| (!offer.retired, offer.revision.as_deref()))))
    };
    matches.sort_by_key(rank);
}

/// One launcher's records, timed: a slow disk or a scanning antivirus shows in the log.
fn timed<T>(launcher: &str, apps: impl FnOnce() -> Vec<T>) -> Vec<T> {
    let started = Instant::now();
    let apps = apps();
    log::debug!("{launcher}: {} apps in {:?}", apps.len(), started.elapsed());
    apps
}

/// What `game` reads of `install`: its version file's stamp there (`version::build`), its package's app.
fn matched(game: &Game, install: &Install) -> Match {
    let package = install.origin.store_id().filter(|id| id.store() == "uwp");
    let build = game.exe.as_deref().and_then(|exe| version::build(&install.location, exe, package.is_some()));
    let app = package.and_then(|id| game.package_apps.iter().find(|(of, _)| of.as_str().eq_ignore_ascii_case(id.as_str())));
    Match { record: game.id.clone(), build, app: app.map(|(_, app)| app.clone()), via: None }
}

/// An install's last step: its final path (`with_final_path`) and the anti-cheat its folders show, merged into what the
/// launcher recorded; its start executable's icon when it has no other. `record_exes` are the version files of the
/// records it matches (blocking).
fn settled(install: Install, record_exes: &[&str]) -> Install {
    let mut install = with_final_path(install);
    let disk = anti_cheat::read(&install, record_exes);
    install.anti_cheat.extend(disk);
    install.anti_cheat.sort();
    install.anti_cheat.dedup();
    if install.art.icon.is_none() {
        // Epic's and Battle.net's icon in Playnite; never a catalog's version file.
        let exe = start_exe(&install).filter(|exe| exe.extension().is_some_and(|ext| ext.eq_ignore_ascii_case("exe")) && exe.is_file());
        install.art.icon = exe.map(Image::File);
    }
    install
}

/// The path of an install's start executable, when it has one.
pub(crate) fn start_exe(install: &Install) -> Option<PathBuf> {
    match &install.origin {
        Origin::Picked(exe) => Some(exe.clone()),
        Origin::Launcher(_) => install.exe.as_ref().map(|exe| install.location.join(exe)),
    }
}

/// The location's final path is one of its folders too, for the process search: a library behind a junction, a
/// package on a mount.
fn with_final_path(mut install: Install) -> Install {
    let resolved = final_path(&install.location).filter(|resolved| !same_path(resolved, &install.location));
    if let Some(resolved) = resolved.filter(|resolved| !install.alternates.iter().any(|had| same_path(had, resolved))) {
        install.alternates.insert(0, resolved);
    }
    install
}

/// The path once links resolve, written as a process's image path is (blocking).
fn final_path(path: &Path) -> Option<PathBuf> {
    let resolved = fs::canonicalize(path).ok()?;
    let text = resolved.to_str()?;
    Some(match text.strip_prefix(r"\\?\UNC\") {
        Some(share) => format!(r"\\{share}").into(),
        None => text.strip_prefix(r"\\?\").unwrap_or(text).into(),
    })
}

/// The full store ID as compared by `same_install`.
pub fn store_key(id: &str) -> Cow<'_, str> {
    if id.bytes().any(|b| b.is_ascii_uppercase()) { Cow::Owned(id.to_ascii_lowercase()) } else { Cow::Borrowed(id) }
}

type ByStoreId<'a> = HashMap<Cow<'a, str>, Vec<&'a Game>>;

fn index_by_store_id(games: &[Game]) -> ByStoreId<'_> {
    let mut by_store_id = ByStoreId::new();
    for game in games {
        for id in &game.store_ids {
            by_store_id.entry(store_key(id.as_str())).or_default().push(game);
        }
    }
    by_store_id
}

fn same_path(a: &Path, b: &Path) -> bool {
    model::normalize_folder(a) == model::normalize_folder(b)
}

fn present(path: &Path) -> bool {
    exists(path, fs::Metadata::is_file)
}

// Protected store packages can refuse even a request for attributes.
fn exists(path: &Path, kind: fn(&fs::Metadata) -> bool) -> bool {
    fs::metadata(path).map_or_else(|e| e.kind() == io::ErrorKind::PermissionDenied, |meta| kind(&meta))
}

#[cfg(test)]
pub(crate) mod tests;
