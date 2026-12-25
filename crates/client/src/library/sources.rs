//! A game's menu: where it runs from (the launchers' installs and an executable the user picked), its trainer's choice, its
//! settings.

use std::{
    collections::HashSet,
    path::{Path, PathBuf},
    sync::Arc,
};

use launchers::Found;
use model::{Origin, Ref, SourceId, Text, normalize_folder};

use super::{
    Edition, Game, GameId, Library, Support,
    edition::{file, program},
    store_ids, title,
};

/// An entry of a game's menu; the shell words it.
#[derive(Clone, Debug, PartialEq)]
pub enum Entry {
    /// Where the game runs from (`Library::sources`) beside it, never picked itself.
    Source,
    /// The programs its trainers may attach to beside it, never picked itself.
    Process,
    /// Another record's trainer, picked by name.
    Trainer,
    /// Back to its own record's trainer.
    OwnTrainer,
    /// A trainer from a file this source imports, its kind's name, as the game's.
    Import(SourceId, Text),
    /// Takes the import in use off the game.
    Unimport,
    /// A list of the trainer's releases beside it, never picked itself.
    Version,
    /// The game's overlay modes beside it, never picked itself.
    Overlay,
    /// The game's hotkeys switch beside it, never picked itself.
    Hotkeys,
    /// Takes the game off the list, or puts it back.
    Hide,
}

/// The settings that remain available while a run holds the install.
pub const GAME_SETTINGS: [Entry; 3] = [Entry::Overlay, Entry::Hotkeys, Entry::Hide];

/// The menu in two groups: the game's (where it runs from, the program to attach to, its settings), then the engine in
/// use's: an importing engine's (`import`: its source and its kind's name) import and removal of the one in use, else the
/// trainer's choice and its release. Where the engine's group starts.
pub fn entries(game: &Game, import: Option<(SourceId, Text)>) -> (Vec<Entry>, usize) {
    let mut entries = vec![Entry::Source, Entry::Process];
    entries.extend(GAME_SETTINGS);
    let engine = entries.len();
    let imported = game.trainer_from().is_some_and(|from| from.record.is_none());
    match import {
        Some((source, name)) => {
            entries.push(Entry::Import(source, name));
            entries.extend(imported.then_some(Entry::Unimport));
        }
        None => {
            entries.push(Entry::Trainer);
            entries.extend(game.trainer_from().map(|_| Entry::OwnTrainer));
            entries.extend((game.support != Support::NoTrainer).then_some(Entry::Version));
        }
    }
    (entries, engine)
}

/// Where a game may run from.
#[derive(Clone, Debug, PartialEq)]
pub struct Source {
    /// The row of the list that has it: the title's copy of another launcher is a game of its own.
    pub game: GameId,
    /// The install that row does not use now.
    pub other: bool,
    /// By its file, where the install has several.
    pub edition: Option<String>,
    /// Its store as printed, else the file that starts, with the edition where that tells it apart.
    pub name: String,
    /// The store's mark, where we have one.
    pub icon: Option<&'static str>,
    /// The user's own executable.
    pub own: bool,
    pub current: bool,
    pub folder: PathBuf,
    /// The executables in `folder` that are named as its, the best first; they may be gone.
    pub exes: Vec<PathBuf>,
}

impl Library {
    /// Where `game` may run from: its title's install of each launcher, in the list's order, then the executable the user
    /// picked. Each has a row for each of its editions.
    pub fn sources(&self, game: &Game) -> Vec<Source> {
        let here = |listed: &&Arc<Game>| listed.id == game.id || (listed.launcher_install().is_some() && same_title(game, listed));
        let told = self.games.iter().filter(here).count() > 1;
        let of = |listed: &Game, picked: bool| {
            let both = [(false, &listed.install), (true, &listed.other)].into_iter();
            let found = both.filter_map(|(other, found)| Some((other, found.as_ref()?)));
            let mut found = found.filter(|(_, found)| found.install.origin.is_picked() == picked);
            found.next().map_or_else(Vec::new, |(other, found)| installs(listed, other, found, told && !picked))
        };
        let mut sources: Vec<Source> = self.games.iter().filter(here).flat_map(|listed| of(listed, false)).collect();
        for source in &mut sources {
            source.current &= source.game == game.id;
        }
        sources.extend(of(game, true));
        sources
    }
}

/// By the catalog's title where both have one, else by a store id the catalog names or by name: a launcher's game no
/// catalog knows has only that.
fn same_title(a: &Game, b: &Game) -> bool {
    let names = |record: &model::Game, game: &Game| {
        let mut ids = game.launcher_install().into_iter().flat_map(store_ids);
        ids.any(|id| record.store_ids.iter().any(|own| own.as_str().eq_ignore_ascii_case(id.as_str())))
    };
    let named = match (&a.record, &b.record) {
        (Some(a), Some(b)) => return title(a) == title(b),
        (Some(record), None) => names(record, b),
        (None, Some(record)) => names(record, a),
        (None, None) => false,
    };
    named || a.search.lines().next() == b.search.lines().next()
}

/// `found`'s row in `game`, or one for each of its editions. `told`: its edition tells it from the title's other games.
fn installs(game: &Game, other: bool, found: &Found, told: bool) -> Vec<Source> {
    let used = game.edition_used();
    let row = |edition: Option<&Edition>| {
        let file = edition.map(|edition| edition.file.clone());
        let own = found.matches.first().and_then(|matched| game.part(&matched.record));
        let record = edition.map(|edition| edition.record.as_ref()).or(own);
        let (what, icon, exes) = match &found.install.origin {
            Origin::Picked(exe) => {
                let started = file.as_deref().and_then(|file| game.edition_exe(found, file)).map_or_else(|| exe.clone(), |(exe, _)| exe);
                (started.file_name().unwrap_or_default().to_string_lossy().into_owned(), None, vec![started])
            }
            Origin::Launcher(own) => {
                let matched = edition.and_then(|edition| found.matches.iter().find(|matched| matched.record == edition.record.id));
                let launcher = matched.map_or_else(|| game.launcher(found), |matched| matched.via.as_ref()).unwrap_or(own).store();
                let named = record.and_then(|record| record.exe.as_deref()).map(Path::new).filter(|exe| program(exe));
                // The launcher's may start another of the install's games.
                let start = found.install.exe.as_deref().filter(|_| edition.is_none()).map(Path::new);
                let exes = named.into_iter().chain(start).map(|exe| found.install.location.join(exe)).collect();
                (launchers::store_name(launcher), launchers::Store::of(launcher).map(|store| store.icon), exes)
            }
        };
        let name = record.filter(|_| told || edition.is_some()).and_then(|record| record.edition.as_deref());
        Source {
            game: game.id.clone(),
            other,
            name: name.map_or(what.clone(), |name| format!("{what} {name}")),
            icon,
            own: found.install.origin.is_picked(),
            current: !other && (file.is_none() || file == used),
            edition: file,
            folder: found.install.location.clone(),
            exes,
        }
    };
    let editions = game.editions(found);
    if editions.is_empty() { vec![row(None)] } else { editions.iter().map(|edition| row(Some(edition))).collect() }
}

pub use launchers::shortcut;

/// The record a user who picks `exe` as `games[at]` means: the title's edition it runs.
pub fn edition<'a>(games: &'a [model::Game], at: usize, exe: &Path) -> &'a model::Game {
    launchers::edition(&games[at], games, exe)
}

/// The game `exe` is when added as `games[at]`: one for all the title's editions in its folder, whichever is added, so it
/// keeps its state.
pub fn added(games: &[model::Game], at: usize, exe: &Path) -> GameId {
    let record = edition(games, at, exe);
    let path = normalize_folder(exe);
    let first = file(record).and_then(|own| {
        let folder = path.strip_suffix(&own).filter(|folder| folder.ends_with('\\'))?;
        let others = games.iter().filter(|other| launchers::apart(record, other)).filter_map(file);
        Some(GameId::exe(Path::new(&format!("{folder}{}", others.chain([own.clone()]).min()?))))
    });
    first.unwrap_or_else(|| GameId::exe(exe))
}

/// The install of `exe`, picked by the user for `record`: read as the edition it runs (blocking).
pub fn pick(record: Option<&model::Game>, all: &[model::Game], exe: &Path) -> Option<Found> {
    launchers::install(record.map(|record| launchers::edition(record, all, exe)), all, exe)
}

/// The name `exe` takes as a game of its own, by the rows' rule (blocking: it reads the folder).
pub fn own_name(exe: &Path) -> String {
    super::facts::name(None, launchers::install(None, &[], exe).as_ref().map(|found| &found.install))
}

/// The catalog games that keep their executable where `exe` is, by index; of a title's editions there, the one it runs
/// (blocking).
pub fn owners(games: &[model::Game], exe: &Path) -> Vec<usize> {
    let held: Vec<&model::Game> = launchers::owners(games, exe).into_iter().map(|(game, _)| game).collect();
    let owners: HashSet<&Ref> =
        held.iter().filter(|game| launchers::edition(game, held.iter().copied(), exe).id == game.id).map(|game| &game.id).collect();
    (0..games.len()).filter(|&at| owners.contains(&games[at].id)).collect()
}

#[cfg(test)]
mod tests {
    use std::sync::Arc;

    use launchers::Found;
    use model::{Origin, Ref, SourceId, StoreId};

    use super::{super::Game, Entry, entries};
    use crate::library::{Choice, GameId, Support, Tab};

    fn id() -> Ref {
        Ref::parse("s:g").unwrap()
    }

    fn install(origin: Origin) -> Found {
        crate::library::tests::found(origin, "", &[(&id(), None)])
    }

    fn record() -> model::Game {
        model::Game {
            id: id(),
            title_id: String::new(),
            name: "G".into(),
            edition: None,
            terms: Vec::new(),
            store_ids: Vec::new(),
            exe: None,
            purchase: Vec::new(),
            standalone: Vec::new(),
            package_apps: Vec::new(),
            cover: None,
            thumbnail: None,
            maps: Vec::new(),
            trainer: None,
        }
    }

    fn game(install: Found, other: Option<Found>) -> Game {
        Game {
            id: GameId::record(&id()),
            name: "G".into(),
            search: "g".into(),
            store: None,
            support: Support::NoTrainer,
            mods: 0,
            stamp: Default::default(),
            hero: None,
            spare: None,
            thumbnail: None,
            record: Some(Arc::new(record())),
            engine: None,
            tabs: Vec::new(),
            releases: Vec::new(),
            parts: Vec::new(),
            picked: None,
            process: None,
            install: Some(install),
            other,
            page: None,
            stores: Vec::new(),
        }
    }

    #[test]
    fn the_menu_has_where_the_game_runs_from_first_and_the_engines_group_last() {
        let (rows, engine) = entries(&game(install(Origin::Launcher(StoreId::parse("steam:1").unwrap())), None), None);
        assert_eq!(rows[..engine], [Entry::Source, Entry::Process, Entry::Overlay, Entry::Hotkeys, Entry::Hide]);
        assert_eq!(rows[engine..], [Entry::Trainer]);
    }

    /// A gog game on the trainer of `record`, else an import.
    fn using(record: Option<&str>) -> Game {
        let engine = model::EngineId::new("e").unwrap();
        let offer = model::Offer {
            id: Ref::parse("t:1").unwrap(),
            engine: engine.clone(),
            cheats: 1,
            builds: None,
            revision: None,
            retired: false,
        };
        let from = Choice { offer, name: "T".into(), record: record.map(|record| Ref::parse(record).unwrap()) };
        let tabs = vec![Tab { engine: engine.clone(), current: Some(from), kept: Vec::new() }];
        Game { engine: Some(engine), tabs, ..game(install(Origin::Launcher(StoreId::parse("gog:1").unwrap())), None) }
    }

    #[test]
    fn a_game_on_another_records_trainer_can_go_back_to_its_own() {
        assert_eq!(entries(&using(Some("t:2")), None).0.last(), Some(&Entry::OwnTrainer));
    }

    #[test]
    fn an_importing_engine_offers_its_import_and_the_removal_of_the_one_in_use_and_no_releases() {
        let imported = Game { support: Support::NotChecked, ..using(None) };
        let tables = SourceId::new("tables").unwrap();
        let kind = model::Text::Plain("Table".into());
        let (all, engine) = entries(&imported, Some((tables.clone(), kind.clone())));
        assert_eq!(all[engine..], [Entry::Import(tables, kind), Entry::Unimport]);
    }

    #[test]
    fn a_game_with_a_trainer_ends_the_menu_with_its_releases() {
        let mut ready = game(install(Origin::Launcher(StoreId::parse("gog:1").unwrap())), None);
        assert!(!entries(&ready, None).0.contains(&Entry::Version));
        ready.support = Support::Ready;
        assert_eq!(entries(&ready, None).0.last(), Some(&Entry::Version));
    }
}
