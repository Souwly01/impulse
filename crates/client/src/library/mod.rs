//! The game list: every installed game with what the app shows about it.

mod choice;
mod collection;
mod edition;
mod engine;
mod executable;
mod facts;
mod find;
mod holds;
mod id;
mod installs;
mod land;
mod links;
mod picked;
mod rows;
mod selection;
pub mod sources;
pub mod titles;

use std::{cmp::Ordering, collections::HashMap, mem, path::Path, sync::Arc};

use launchers::Found;
use model::{EngineId, Image, Imported, Install, MapOffer, Match, Offer, Origin, Ref, SourceId, StoreId};

pub use choice::{Choice, Tab};
pub use edition::Edition;
pub use find::Find;
pub use holds::{Hold, Holds};
pub use id::GameId;
pub use land::Landing;
pub use launchers::{Store, store_icon};
pub use links::Links;
pub use picked::{Picked, PickedSnapshot};
pub use rows::{Installs, browse, kept, scan};
pub use selection::{Chosen, Removed, Selections};

#[cfg(test)]
mod tests;

#[derive(Clone, Copy, PartialEq)]
pub enum Support {
    Ready,
    /// The installed build is newer than the trainer knows.
    UpdatePending,
    /// There is a trainer, but the game version could not be read.
    Unverified,
    /// The trainer names no builds, so none is checked.
    NotChecked,
    NoTrainer,
}

/// What a trainer copy was asked for: it is asked for again when any of it changes.
#[derive(Clone, Debug, Default, PartialEq, Eq, Hash)]
pub struct Stamp {
    /// The trainer in use, its own record's or the one the user chose.
    pub trainer: Option<Ref>,
    pub revision: Option<String>,
    /// The installed build.
    pub build: Option<u32>,
    /// The release the user chose, in place of the one that fits the build; set by whoever asks, never by the library.
    pub version: Option<String>,
}

#[derive(Clone)]
pub struct Game {
    pub id: GameId,
    /// Original spelling; the text role controls capitalization.
    pub name: Arc<str>,
    /// Lower-case display name, then the launcher's label if different, one per line.
    pub search: String,
    /// The launcher's name in upper case; `None` for a picked executable.
    pub store: Option<Arc<str>>,
    pub support: Support,
    pub mods: u32,
    pub stamp: Stamp,
    pub hero: Option<Image>,
    /// The banner's when the hero does not load.
    pub spare: Option<Image>,
    pub thumbnail: Option<Image>,
    /// The catalog's record it shows, for asking for the trainer and the maps; `None`: no catalog names the install.
    pub record: Option<Arc<model::Game>>,
    /// The engine in use; `None` until the list resolved it: its own trainer's.
    pub engine: Option<EngineId>,
    /// What it has of each engine.
    pub tabs: Vec<Tab>,
    /// The title's releases with a trainer, one per trainer (`others`).
    pub releases: Vec<Release>,
    /// The records of its installs that are different editions, and those with an edition's file; none for one game.
    pub parts: Vec<Arc<model::Game>>,
    /// The edition the user picked, by its file; it may be gone from the install. Read by `Library::select`.
    pub picked: Option<Arc<str>>,
    /// The program its trainers attach to in place of the one each names, by its file name, as the user chose.
    pub process: Option<Arc<str>>,
    /// The install in use, with the records it is: a launcher's, or an executable the user picked; `None` for a
    /// catalog game (`browse`).
    pub install: Option<Found>,
    /// The other one, when the game has both.
    pub other: Option<Found>,
    /// The install's page in its launcher: the launcher's name and the URI.
    pub page: Option<(&'static str, String)>,
    /// Where to get a game not installed: a page per store of the title (`browse`).
    pub stores: Vec<(&'static Store, String)>,
}

impl Game {
    pub fn installed(&self) -> bool {
        self.install.is_some()
    }

    pub fn record_id(&self) -> Option<&Ref> {
        self.record.as_ref().map(|record| &record.id)
    }

    /// What it has of the engine in use.
    pub fn active_tab(&self) -> Option<&Tab> {
        self.tabs.iter().find(|tab| Some(&tab.engine) == self.engine.as_ref())
    }

    /// The trainer used there instead of its own, as the user chose (`Library::relink`).
    pub fn trainer_from(&self) -> Option<&Choice> {
        self.choice_for(self.engine.as_ref()?)
    }

    /// Its record's maps.
    pub fn maps(&self) -> &[MapOffer] {
        self.record.as_ref().map_or(&[], |record| &record.maps)
    }

    /// The folder of the install in use.
    pub fn location(&self) -> Option<&Path> {
        self.install.as_ref().map(|found| found.install.location.as_path())
    }

    /// What the trainer's record reads of the install in use.
    pub fn matched(&self) -> Option<&Match> {
        self.matched_in(self.install.as_ref()?)
    }

    pub fn install_in_use(&self) -> Option<&Install> {
        Some(&self.install.as_ref()?.install)
    }

    fn launcher_install(&self) -> Option<&Found> {
        [&self.install, &self.other].into_iter().flatten().find(|found| !found.install.origin.is_picked())
    }

    fn launcher_ids(&self) -> impl Iterator<Item = (&model::Game, &StoreId)> + Clone {
        let pair = self.record.as_deref().zip(self.launcher_install());
        pair.into_iter().flat_map(|(record, found)| store_ids(found).map(move |id| (record, id)))
    }

    /// The records its installs are.
    fn matches(&self) -> impl Iterator<Item = &Match> {
        [&self.install, &self.other].into_iter().flatten().flat_map(|found| &found.matches)
    }

    /// The trainer in use: the chosen one, else its own when the engine in use is its own's.
    pub fn offer(&self) -> Option<&Offer> {
        match &self.engine {
            Some(engine) => self.offer_for(engine),
            None => self.record.as_ref()?.trainer.as_ref(),
        }
    }

    /// Whether the source of the trainer in use gave it up.
    pub fn retired(&self) -> bool {
        self.offer().is_some_and(|offer| offer.retired)
    }

    /// Whether the trainer in use is to be updated for the installed build: a retired one never is.
    pub fn update_pending(&self) -> bool {
        self.support == Support::UpdatePending && !self.retired()
    }

    /// Whether any engine has a trainer for it, one kept but not in use too.
    pub fn any_trainer(&self) -> bool {
        self.offer().is_some() || !self.tabs.is_empty()
    }

    /// What a trainer link names for the trainer in use: its record, else the import's offer; `None` without one.
    pub fn trainer_link(&self) -> Option<&Ref> {
        match self.trainer_from() {
            Some(from) => Some(from.names()),
            None => self.record.as_ref().filter(|_| self.offer().is_some()).map(|record| &record.id),
        }
    }

    fn switch(&mut self) {
        if let (Some(install), Some(other)) = (&mut self.install, &mut self.other) {
            mem::swap(install, other);
            self.picked = None;
            self.judge();
        }
    }

    /// Forgets the picked executable. `false`: it was the only install.
    fn unpick(&mut self) -> bool {
        if self.install.as_ref().is_some_and(|found| found.install.origin.is_picked()) {
            let Some(launcher) = self.other.take() else { return false };
            self.install = Some(launcher);
            self.picked = None;
            self.judge();
        }
        self.other = None;
        true
    }

    /// What follows from the install and the trainer in use: the store, the build's support, the mods, the stamp.
    fn judge(&mut self) {
        (self.support, self.mods, self.stamp) = self.verdict(self.offer(), self.trainer_from());
        let launcher = self.install.as_ref().map(|found| self.launcher(found));
        self.store = launcher.map_or_else(|| self.record.as_deref().map(|record| store_of(record).into()), |id| id.map(store_name));
        self.page = launcher.flatten().and_then(launchers::page);
    }
}

pub struct Library {
    games: Vec<Arc<Game>>,
    /// The source's games the list was made of: where a game may take another record's trainer from.
    pub catalog: Arc<Vec<model::Game>>,
    /// Row order is fixed for the life of a list; removing an install makes a new list.
    by_id: HashMap<GameId, usize>,
    /// Each record its rows hold, to the row it shows in (`row_of`).
    by_record: HashMap<Ref, GameId>,
    /// Picks kept by an older key, with the row each went to: `Picked::moved` follows.
    picks_moved: HashMap<GameId, picked::Relocation>,
    /// Moved installs and old keys of installs split into playable titles.
    installs_moved: Vec<(GameId, GameId)>,
}

/// Another record of a game's title, whose trainer the game may use instead of its own.
#[derive(Clone)]
pub struct Release {
    pub record: Arc<model::Game>,
    /// Its store and edition, as the app prints them.
    pub store: Arc<str>,
}

impl Release {
    fn of(record: &model::Game) -> Self {
        Self { store: release_of(record).into(), record: Arc::new(record.clone()) }
    }
}

pub enum Forgotten {
    Missing,
    Switched,
    Removed(Library),
}

impl Library {
    fn new(games: Vec<Arc<Game>>, catalog: Arc<Vec<model::Game>>) -> Self {
        let mut by_id = HashMap::with_capacity(games.len());
        for (at, game) in games.iter().enumerate() {
            by_id.entry(game.id.clone()).or_insert(at);
        }
        let mut list = Self { games, catalog, by_id, by_record: HashMap::new(), picks_moved: HashMap::new(), installs_moved: Vec::new() };
        list.index();
        list
    }

    /// Indexes each record's row again: a pick may add or take one.
    fn index(&mut self) {
        self.by_record.clear();
        for (record, at) in rows::bindings(self.games.iter().map(Arc::as_ref)) {
            self.by_record.entry(record.clone()).or_insert_with(|| self.games[at].id.clone());
        }
    }

    /// The row showing the record, else one holding it, else the row that took its pick.
    pub fn row_of(&self, record: &Ref) -> Option<&GameId> {
        self.by_record.get(record).or_else(|| {
            if self.picks_moved.is_empty() {
                return None;
            };
            self.picks_moved.get(&GameId::record(record))?.row.as_ref()
        })
    }

    /// State follows a relocated pick even when another row also shows its record.
    pub fn moved_to(&self, id: &GameId) -> Option<&GameId> {
        if let Some(pick) = self.picks_moved.get(id) {
            return pick.row.as_ref();
        }
        self.installs_moved.iter().find(|(from, _)| from == id).map(|(_, to)| to).or_else(|| self.by_record.get(&id.as_record()?))
    }

    pub fn games(&self) -> &[Arc<Game>] {
        &self.games
    }

    pub fn game(&self, id: &GameId) -> Option<&Arc<Game>> {
        self.games.get(*self.by_id.get(id)?)
    }

    fn game_mut(&mut self, id: &GameId) -> Option<&mut Game> {
        self.games.get_mut(*self.by_id.get(id)?).map(Arc::make_mut)
    }

    /// Uses the game's other install and keeps the choice in `picked`.
    pub fn switch(&mut self, id: &GameId, picked: &mut Picked) -> bool {
        let Some(game) = self.game_mut(id) else { return false };
        game.switch();
        let used = game.install.as_ref().is_some_and(|found| found.install.origin.is_picked());
        picked.set_used(picked.key(id, &self.picks_moved), used);
        true
    }

    /// Uses `install`, an executable the user picked, as the game's active source and keeps it in `picked`; the edition
    /// it runs is picked with it.
    pub fn pick(&mut self, id: &GameId, install: Found, picked: &mut Picked, selections: &mut Selections) {
        picked.keep(picked.key(id, &self.picks_moved), &install);
        let catalog = self.catalog.clone();
        if let Some(game) = self.game_mut(id) {
            let was = game.edition_used();
            game.other = [game.install.take(), game.other.take()].into_iter().flatten().find(|found| !found.install.origin.is_picked());
            game.install = Some(install);
            game.tell_apart(|id| catalog.iter().find(|record| record.id == *id));
            game.picked = None;
            game.judge();
            if let Some(edition) = game.edition_started() {
                selections.use_edition(id, was.as_deref().unwrap_or(&edition), &edition);
            }
            self.index();
        }
    }

    /// Forgets the game's picked executable in `picked` and updates the list.
    pub fn forget(&mut self, id: &GameId, picked: &mut Picked) -> Forgotten {
        picked.forget(picked.key(id, &self.picks_moved));
        let Some(game) = self.game_mut(id) else { return Forgotten::Missing };
        if game.unpick() {
            self.index();
            return Forgotten::Switched;
        }
        let games = self.games.iter().filter(|game| game.id != *id).cloned().collect();
        Forgotten::Removed(Self::new(games, self.catalog.clone()))
    }

    /// Gives each game the engine and trainer `selections` chose of the engines `on`, an older build's link taking its
    /// engine once its trainer is listed. Returns games whose selected engine or trainer stamp changed.
    pub fn select(&mut self, selections: &mut Selections, imports: &[Imported], on: &[EngineId]) -> Vec<GameId> {
        selections.resolve(&self.catalog, imports);
        let (mut read, mut shown) = (Vec::new(), false);
        for game in &mut self.games {
            if let Some(picked) = selections.edition(&game.id).filter(|picked| game.picked.as_deref() != Some(picked)) {
                let game = Arc::make_mut(game);
                let (was, record) = (game.stamp.clone(), game.record_id().cloned());
                game.use_edition(picked);
                shown |= game.record_id() != record.as_ref();
                if game.stamp != was {
                    read.push(game.id.clone());
                }
            }
        }
        // `row_of` finds a record's row by the one shown first.
        if shown {
            self.index();
        }
        let changed = self.relink(|game| selections.chosen(&game.id, game.edition().as_deref()), imports, on);
        read.retain(|id| !changed.contains(id));
        [changed, read].concat()
    }

    /// Gives each game what `chosen` names (`choice::resolve`).
    fn relink(&mut self, chosen: impl Fn(&Game) -> Chosen, imports: &[Imported], on: &[EngineId]) -> Vec<GameId> {
        let selections: Vec<_> = self.games.iter().map(|game| chosen(game)).collect();
        let ids = selections.iter().flat_map(|selection| &selection.engines).flat_map(|(_, current, kept)| current.iter().chain(kept));
        let find = choice::lookup(&self.catalog, imports, ids);
        let mut changed = Vec::new();
        for (game, mut selection) in self.games.iter_mut().zip(selections) {
            let process = selection.process.take();
            if process.as_deref() != game.process.as_deref() {
                Arc::make_mut(game).process = process.map(Into::into);
            }
            let (engine, tabs) = choice::resolve(game, selection, on, &find);
            if (&engine, &tabs) != (&game.engine, &game.tabs) {
                let game = Arc::make_mut(game);
                let switched = game.engine != engine;
                let was = game.stamp.clone();
                (game.engine, game.tabs) = (engine, tabs);
                game.judge();
                if switched || game.stamp != was {
                    changed.push(game.id.clone());
                }
            }
        }
        changed
    }

    /// The games that keep `trainer` (`Choice::names`), in use or not.
    pub fn keeping<'a>(&'a self, trainer: &'a Ref) -> impl Iterator<Item = &'a Arc<Game>> {
        self.games.iter().filter(move |game| game.trainer_ids().any(|id| id == trainer))
    }

    /// `keeping` for many trainers in one pass, in library order.
    pub fn keeping_many<'a>(&'a self, trainers: impl IntoIterator<Item = &'a Ref>) -> HashMap<&'a Ref, Vec<&'a Game>> {
        let mut groups: HashMap<_, Vec<&Game>> = trainers.into_iter().map(|id| (id, Vec::new())).collect();
        for game in &self.games {
            for id in game.trainer_ids() {
                if let Some(group) = groups.get_mut(id)
                    && group.last().is_none_or(|last| !std::ptr::eq(*last, game.as_ref()))
                {
                    group.push(game);
                }
            }
        }
        groups
    }

    /// The catalog's records with a trainer, by index, in the trainer picker's order: `game`'s own first, then its
    /// title's, then the other editions of its install, then the likest to its name.
    pub fn trainer_records(&self, game: &Game) -> Vec<usize> {
        let with: Vec<usize> = (0..self.catalog.len()).filter(|&at| self.catalog[at].trainer.is_some()).collect();
        let mut order: Vec<usize> =
            titles::likeness(&game.name, with.iter().map(|&at| self.catalog[at].name.as_str())).into_iter().map(|at| with[at]).collect();
        let ids = game.launcher_ids();
        let same = |record: &model::Game| ids.clone().any(|(own, id)| launchers::same_install(record, own, id));
        let group = |record: &model::Game| {
            if game.record.as_deref().is_some_and(|own| title(own) == title(record)) {
                0
            } else if same(record) || game.matches().any(|matched| matched.record == record.id) {
                1
            } else {
                2
            }
        };
        order.sort_by_key(|&at| (group(&self.catalog[at]), game.record_id() != Some(&self.catalog[at].id)));
        order
    }
}

/// The launcher ids `found`'s folder is recorded under: its own, its aliases, the other launchers' there.
fn store_ids(found: &Found) -> impl Iterator<Item = &StoreId> + Clone {
    let install = &found.install;
    let others = found.matches.iter().filter_map(|matched| matched.via.as_ref());
    install.origin.store_id().into_iter().chain(&install.aliases).chain(others)
}

/// A catalog's title: two sources' titles never mix.
type Title<'a> = (&'a SourceId, &'a str);

fn title(record: &model::Game) -> Title<'_> {
    (record.id.source(), &record.title_id)
}

fn trainer_id(record: &model::Game) -> Option<&Ref> {
    record.trainer.as_ref().map(|offer| &offer.id)
}

/// Lower-case display names in list order, ignoring search aliases and a leading "the".
pub fn by_name(a: &str, b: &str) -> Ordering {
    let a = a.split('\n').next().unwrap_or_default();
    let b = b.split('\n').next().unwrap_or_default();
    let (x, y) = (a.strip_prefix("the ").unwrap_or(a), b.strip_prefix("the ").unwrap_or(b));
    x.cmp(y).then(a.cmp(b))
}

/// A record's first store in upper case, as the app prints it.
pub fn store_of(record: &model::Game) -> String {
    record.store_ids.first().map_or(String::new(), |id| launchers::store_name(id.store()))
}

/// `store_of` with the record's edition: what tells a title's releases apart.
pub fn release_of(record: &model::Game) -> String {
    let store = store_of(record);
    record.edition.as_ref().map_or(store.clone(), |edition| format!("{store} {edition}").trim_start().to_owned())
}

/// The launcher's name; `None` for a picked executable.
fn store(origin: &Origin) -> Option<Arc<str>> {
    origin.store_id().map(store_name)
}

fn store_name(id: &StoreId) -> Arc<str> {
    launchers::store_name(id.store()).into()
}
