//! The rows the launchers' installs and the user's picks make with a catalog.

use std::{
    collections::{BTreeMap, BTreeSet, HashMap, HashSet},
    path::{Path, PathBuf},
    sync::Arc,
    time::Instant,
};

use launchers::Found;
use model::{AppKind, Ref, StoreId};

use super::{
    Game, GameId, Library, PickedSnapshot, Release, Stamp, Support, Title, by_name, collection, facts, installs,
    picked::{Pick, Relocation},
    store, title,
};
use crate::{
    media::{self, Media, Squares},
    storage::Paths,
};

/// The list the last scan's installs make, shown while the launchers are read again; `None` before a first scan
/// (blocking).
pub fn kept(all: &Arc<Vec<model::Game>>, picked: &PickedSnapshot, paths: &Paths) -> Option<Library> {
    let (found, mut members) = installs::kept(paths)?;
    let picks = picked.installs(all);
    (!found.is_empty() || picks.iter().any(|pick| pick.found.is_some())).then(|| list(all, found, picks, Vec::new(), &mut members, paths))
}

/// A scan's installs, kept for the next start only once its list is shown.
pub struct Installs(Vec<Found>, BTreeSet<GameId>);

impl Installs {
    /// Writes `installs.json` (blocking).
    pub fn keep(&self, paths: &Paths) {
        installs::keep(paths, &self.0, &self.1);
    }
}

/// Reads the launchers and the picked executables now (blocking; minutes on a cold disk with hundreds of games). The
/// installs to keep come only with a catalog: kept without one, they would lose the records they match.
pub fn scan(all: &Arc<Vec<model::Game>>, picked: &PickedSnapshot, paths: &Paths) -> (Library, Option<Installs>) {
    let started = Instant::now();
    let found = launchers::scan(all);
    let picks = picked.installs(all);
    let mut per_store = BTreeMap::<Arc<str>, usize>::new();
    for found in &found {
        *per_store.entry(store(&found.install.origin).unwrap_or_default()).or_default() += 1;
        let read: Vec<String> = found
            .matches
            .iter()
            .map(|m| {
                let via = m.via.as_ref().map_or(String::new(), |id| format!(" via {id}"));
                format!("{} v{}{via}", m.record, m.build.map_or("?".into(), |b| b.to_string()))
            })
            .collect();
        log::debug!("[{:?}] {} @ {}", found.install.origin, read.join(", "), found.install.location.display());
    }
    let stores: Vec<String> = per_store.iter().map(|(store, n)| format!("{store} {n}")).collect();
    let picked = picks.iter().filter(|pick| pick.found.is_some()).count();
    log::info!("Library: {} installed, {picked} picked in {:?}: {}", found.len(), started.elapsed(), stores.join(", "));
    // Moves only from a scan with a catalog, the one whose installs are kept.
    let (moves, mut members) = if !all.is_empty()
        && let Some((before, members)) = installs::kept(paths)
    {
        (installs::moved(&before, &found), members)
    } else {
        Default::default()
    };
    for (from, to) in &moves {
        log::debug!("moved: {from} -> {to}");
    }
    let keep = (!all.is_empty()).then(|| found.clone());
    squares(&found, &picks, &Media::Pictures.dir(paths));
    let library = list(all, found, picks, moves, &mut members, paths);
    (library, keep.map(|found| Installs(found, members)))
}

/// Makes the square of each game's local cover or icon not made yet, picks included: `list` only finds them, so the
/// kept list at start never waits on a decode (blocking: a decode each).
pub(super) fn squares(found: &[Found], picks: &[Pick], cache: &Path) {
    let started = Instant::now();
    let picked = picks.iter().filter_map(|pick| pick.found.as_ref());
    let listed = found.iter().chain(picked).filter(|found| listed(found));
    let made = listed.filter_map(|found| media::thumbnail(cache, &found.install.art, Squares::Make)).count();
    log::debug!("squares: {made} in {:?}", started.elapsed());
}

/// Whether `found` makes a row: a game, or what a record names (a tool, runtime or DLC no record names stays out).
fn listed(found: &Found) -> bool {
    found.install.kind == AppKind::Game || !found.matches.is_empty()
}

/// The rows `found` and `picks` make with `all` (blocking: art known to be missing is a file per game).
pub(super) fn list(
    all: &Arc<Vec<model::Game>>,
    found: Vec<Found>,
    mut picks: Vec<Pick>,
    mut moves: Vec<(GameId, GameId)>,
    members: &mut BTreeSet<GameId>,
    paths: &Paths,
) -> Library {
    collection::relocate(members, &mut moves);
    let catalog = Catalog::new(all, Media::Pictures.dir(paths));
    let mut rows = Rows::new(&catalog);
    for (id, found) in found.into_iter().flat_map(|found| collection::split(found, all, &catalog.by_id, &mut picks, &mut moves, members)) {
        rows.add(id, found);
    }
    // A row's own pick holds it even when its file is gone: an older key never takes it.
    let (keyed, older): (Vec<Pick>, Vec<Pick>) = picks.into_iter().partition(|pick| pick.key.as_record().is_none());
    rows.held = keyed.iter().map(|pick| pick.key.clone()).collect();
    for pick in keyed.into_iter().chain(older) {
        rows.place(pick, &moves);
    }
    let Rows { mut games, at, picks_moved, .. } = rows;
    for game in &mut games {
        game.tell_apart(|id| catalog.by_id.get(id).copied());
    }
    // A proven member move holds even when the member's file is missing this scan.
    moves.retain(|(from, to)| (at.contains_key(to) || from.collection().is_some()) && !at.contains_key(from));
    games.sort_by(|a, b| by_name(&a.search, &b.search));
    let games = games.into_iter().map(Arc::new).collect();
    Library { picks_moved, installs_moved: moves, ..Library::new(games, all.clone()) }
}

/// What a row takes from the catalog: its record, and what the other records of its title have.
struct Catalog<'a> {
    by_id: HashMap<&'a Ref, &'a model::Game>,
    // Steam art also serves an Epic or GOG install when the title has a Steam release.
    steam_apps: HashMap<Title<'a>, u32>,
    with_trainer: HashMap<Title<'a>, Vec<&'a model::Game>>,
    art_cache: PathBuf,
}

impl<'a> Catalog<'a> {
    fn new(all: &'a [model::Game], art_cache: PathBuf) -> Self {
        let mut steam_apps = HashMap::new();
        let mut with_trainer = HashMap::<Title, Vec<&model::Game>>::new();
        let mut seen_trainers = HashSet::new();
        for game in all {
            if let Some(offer) = &game.trainer
                && seen_trainers.insert((title(game), &offer.id))
            {
                with_trainer.entry(title(game)).or_default().push(game);
            }
            if let Some(app) = game.store_ids.iter().find_map(StoreId::steam_app) {
                steam_apps.entry(title(game)).or_insert(app);
            }
        }
        Self { by_id: all.iter().map(|game| (&game.id, game)).collect(), steam_apps, with_trainer, art_cache }
    }

    fn row(&self, id: GameId, found: Found) -> Option<Game> {
        let Some(entry) = found.matches.first().and_then(|m| self.by_id.get(&m.record).copied()) else {
            return listed(&found).then(|| game(id, None, Some(found), None, &self.art_cache));
        };
        let title_app = self.steam_apps.get(&title(entry)).copied();
        let releases = self.with_trainer.get(&title(entry)).into_iter().flatten().map(|record| Release::of(record)).collect();
        Some(Game { releases, ..game(id, Some(entry.clone()), Some(found), title_app, &self.art_cache) })
    }
}

/// The rows while they are made.
struct Rows<'a> {
    catalog: &'a Catalog<'a>,
    games: Vec<Game>,
    at: HashMap<GameId, usize>,
    // The rows no other pick may take.
    held: HashSet<GameId>,
    picks_moved: HashMap<GameId, Relocation>,
}

impl<'a> Rows<'a> {
    fn new(catalog: &'a Catalog<'a>) -> Self {
        Self { catalog, games: Vec::new(), at: HashMap::new(), held: HashSet::new(), picks_moved: HashMap::new() }
    }

    /// Whether `found` made the row `id`: the first install of an id is its row.
    fn add(&mut self, id: GameId, found: Found) -> bool {
        if self.at.contains_key(&id) {
            return false;
        }
        let Some(game) = self.catalog.row(id.clone(), found) else { return false };
        self.at.insert(id, self.games.len());
        self.games.push(game);
        true
    }

    /// Puts `pick` on the row it is kept by, or that row's install `moves` took elsewhere. One kept by its record (an
    /// older key) goes to that record's launcher row while that has none, and else it is a row of its own.
    fn place(&mut self, pick: Pick, moves: &[(GameId, GameId)]) {
        let moved = moves.iter().find(|(from, _)| *from == pick.key).map(|(_, to)| to).filter(|id| !self.held.contains(*id));
        let older = pick.key.as_record();
        let row = match &older {
            None => self.at.get(&pick.key).or_else(|| self.at.get(moved?)).copied(),
            Some(record) => bindings(self.games.iter()).find(|(of, row)| *of == record && self.free(&self.games[*row])).map(|(_, row)| row),
        };
        if let Some(row) = row {
            let game = &mut self.games[row];
            game.other = pick.found;
            if pick.used && game.other.is_some() {
                game.switch();
            }
            let id = game.id.clone();
            self.held.insert(id.clone());
            return self.relocate(pick.key, id, pick.record);
        }
        let member = moved.filter(|to| to.collection().is_some());
        let Some(found) = pick.found else {
            if older.is_some() || member.is_some() {
                self.picks_moved.insert(pick.key, Relocation { row: member.cloned(), record: pick.record });
            }
            return;
        };
        // Without a catalog an older key stays: its record's row is not known.
        let id = match older.is_some() && !self.catalog.by_id.is_empty() {
            true => GameId::of(&found.install),
            false => member.unwrap_or(&pick.key).clone(),
        };
        let taken = older.is_some() && self.held.contains(&id);
        if !taken && self.add(id.clone(), found) {
            self.relocate(pick.key, id, pick.record);
        }
    }

    /// Whether an older pick may go to `game`'s row.
    fn free(&self, game: &Game) -> bool {
        let launcher = game.install.as_ref().is_some_and(|found| !found.install.origin.is_picked());
        launcher && game.other.is_none() && !self.held.contains(&game.id)
    }

    fn relocate(&mut self, from: GameId, to: GameId, record: Option<Ref>) {
        if from != to {
            self.picks_moved.insert(from, Relocation { row: Some(to), record });
        }
    }
}

/// Each record the rows hold, with its row: the rows showing it first, then those holding it. A record's first is
/// its row.
pub(super) fn bindings<'a>(games: impl Iterator<Item = &'a Game> + Clone) -> impl Iterator<Item = (&'a Ref, usize)> {
    let shown = games.clone().enumerate().filter_map(|(at, game)| Some((game.record_id()?, at)));
    shown.chain(games.enumerate().flat_map(|(at, game)| game.matches().map(move |matched| (&matched.record, at))))
}

/// The catalog record `id` as a game not installed, shown as `shown_as` (its own id, or a starred install's that is
/// gone), with its title's stores (blocking: the art known to be missing is a file per game, the store apps are in the
/// registry); `None` once the record is gone.
pub fn browse(all: &[model::Game], id: &Ref, shown_as: GameId, paths: &Paths) -> Option<Game> {
    let entry = all.iter().find(|record| record.id == *id)?;
    let siblings = || all.iter().filter(|record| title(record) == title(entry));
    let title_app = siblings().flat_map(|record| &record.store_ids).find_map(StoreId::steam_app);
    let mut game = game(shown_as, Some(entry.clone()), None, title_app, &Media::Pictures.dir(paths));
    let uris = siblings().flat_map(|record| record.purchase.iter().map(String::as_str));
    game.stores = launchers::store_links(&entry.name, uris);
    Some(game)
}

/// `title_app`: the Steam app of the title, whose art serves any of its records.
pub(super) fn game(id: GameId, entry: Option<model::Game>, install: Option<Found>, title_app: Option<u32>, art_cache: &Path) -> Game {
    let local = install.as_ref().map(|found| &found.install);
    let app = local.and_then(|install| install.origin.store_id()).and_then(StoreId::steam_app).or(title_app);
    let facts = facts::of(app, entry.as_ref(), local, art_cache);
    let mut search = facts.name.to_lowercase();
    // A launcher may name a specific edition. A collection's label belongs to the bundle, not each member.
    if entry.is_some()
        && id.collection().is_none()
        && let Some(label) = local.and_then(|install| install.label.as_deref())
        && !label.trim().is_empty()
        && !label.eq_ignore_ascii_case(&facts.name)
    {
        search.push('\n');
        search.push_str(&label.to_lowercase());
    }
    let mut game = Game {
        id,
        name: facts.name.into(),
        search,
        store: None,
        support: Support::NoTrainer,
        mods: 0,
        stamp: Stamp::default(),
        hero: facts.hero,
        spare: facts.spare,
        thumbnail: facts.thumbnail,
        record: entry.map(Arc::new),
        engine: None,
        tabs: Vec::new(),
        releases: Vec::new(),
        parts: Vec::new(),
        picked: None,
        process: None,
        install,
        other: None,
        page: None,
        stores: Vec::new(),
    };
    game.judge();
    game
}
