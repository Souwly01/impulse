//! The game list: the source's catalog joined with the installed games and the executables the user picked,
//! and the game open in the page.

mod code;
mod importing;
mod imports;
mod picker;
mod scan;
mod search;
mod sidebar;
mod source;
mod source_menu;
mod tables;
mod tables_list;

use std::{
    collections::HashMap,
    mem,
    path::{Path, PathBuf},
    sync::Arc,
    time::{Duration, Instant},
};

use blocking::unblock;
use client::{
    Registry,
    library::{self as listing, Game, GameId, Holds, Links, Picked, Selections, sources},
    storage::Paths,
};
use futures::channel::oneshot;
use gpui_kit::{App, Context, Entity, EventEmitter, Task, Window};
use model::{Failure, FailureKind, ImportKind, Imported, Ref, SourceId};
use scan::{catalog, listen, refresh, rescan};

use crate::{
    engines::Engines,
    settings::Settings,
    sources::{Sources, SourcesChanged},
};
pub use code::{ask_trust, save_trust};
pub use importing::{Changes, Doing, Done, Importing, import};
pub use picker::GamePicker;
pub use search::{Commands, Games};
pub use sidebar::{Actions, Favorite, Marks, Played, Sidebar, catalog_failed, edge as sidebar_edge, vacant};
pub use source_menu::{SourcePick, hide_face, pick_entry, pick_source, source_items, source_options, version_rows};
pub use tables::{remove_from_game, replace_file};
pub use tables_list::TablesList;

pub enum LibraryEvent {
    Listed,
    /// Another game is open: the user's pick, or the first when the open one left the list.
    Opened,
    /// A game's install changed, and with it maybe its trainer, or the program to attach to.
    Switched,
    /// The user linked a game to a title for its maps, or took the link away.
    Linked,
    /// The user chose another record's trainer for the game, or its own again.
    Retrained(GameId),
    /// An import or a replace's check began: its dialog shows `importing`.
    Importing,
    /// The import under way moved on (a stage, its end, its commit) or was let go. Not a notify: a copy's progress
    /// would rebuild every view of the library.
    ImportChanged,
    /// An import deleted: what the user kept of it goes too.
    Deleted(Ref),
}

/// What `+ ADD` found for an executable.
#[derive(Clone)]
pub struct Found {
    pub exe: PathBuf,
    /// The catalog: the list is scanned again with it.
    pub games: Arc<Vec<model::Game>>,
    /// Indices into `games` of those that keep their executable where `exe` is.
    pub owners: Vec<usize>,
    /// The name it takes as a game of its own.
    pub named: String,
}

pub struct Library {
    registry: Arc<Registry>,
    settings: Entity<Settings>,
    /// Which engines are on: a game's choice of one off gives way.
    engines: Entity<Engines>,
    /// What the runs occupy: a game's install, an engine's trainers, a trainer's file (`tables.rs`).
    holds: Holds,
    paths: Paths,
    picked: Picked,
    links: Links,
    selections: Selections,
    /// What the sources importing list now: a trainer link may name one.
    imports: Vec<Imported>,
    /// What each importing source takes, as of its last list.
    kinds: Vec<(SourceId, ImportKind)>,
    importing: Option<Importing>,
    /// `None` until the first list: a list is made even without a catalog.
    list: Option<listing::Library>,
    /// Why there is no catalog, while there is none: the list holds the launchers' games without their records.
    catalog_failure: Option<Failure>,
    /// The listed game open, kept in the prefs.
    open: Option<GameId>,
    /// A catalog game open in its place, not installed.
    browsed: Option<Arc<Game>>,
    /// The record of the browse under way, until it shows, and whether it opens (else it refreshes the one shown): a
    /// list made meanwhile asks again with its catalog.
    wanted: Option<(Ref, bool)>,
    /// The id the browse shows under: a starred install's that is gone, else the record's.
    shown_as: Option<GameId>,
    // Replaced by the next browse, dropped by an open: a late one never lands.
    _browsing: Option<Task<()>>,
    // Dropped by a reload.
    _listing: Task<()>,
    _imports: Task<()>,
    // A newer scan's list or `installs.json` is never overwritten by an older one.
    scan_seq: u64,
    scanned: bool,
    catalog_ready: bool,
    catalog_asked: Instant,
    /// Games added since the last scan landed: told by the next one whether it lists them.
    adding: Vec<(GameId, oneshot::Sender<Option<GameId>>)>,
    /// The executables being read for `pick`; a later choice of the game's source drops its own.
    picking: HashMap<GameId, Task<()>>,
}

impl EventEmitter<LibraryEvent> for Library {}

/// A listed row or its badges may have changed. Opening a game only changes selection.
struct RowsChanged;
impl EventEmitter<RowsChanged> for Library {}

/// Imports may arrive before the first scan. A kept tab can change without a trainer reload.
struct TablesChanged;
impl EventEmitter<TablesChanged> for Library {}

fn rows_changed(cx: &mut Context<Library>) {
    cx.emit(TablesChanged);
    cx.emit(RowsChanged);
    cx.notify();
}

/// The catalog settled or the executable owners changed.
pub struct OwnersChanged;
impl EventEmitter<OwnersChanged> for Library {}

// A session kept open for days asks again at most this often; a trainer's update comes with the catalog.
const ASK_AGAIN: Duration = Duration::from_secs(3600);

impl Library {
    pub fn new(
        registry: Arc<Registry>,
        paths: &Paths,
        settings: Entity<Settings>,
        sources: &Entity<Sources>,
        engines: Entity<Engines>,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) -> Self {
        cx.observe(&engines, |library, _, cx| library.relink(cx)).detach();
        // Back from the tray or another app: no timer runs while nobody looks.
        cx.observe_window_activation(window, |library, window, cx| {
            if window.is_window_active() {
                library.ask_again(cx);
            }
        })
        .detach();
        cx.subscribe(sources, |library, _, changed: &SourcesChanged, cx| {
            if changed.plays {
                library.relist(cx);
            }
        })
        .detach();
        // Opens once the list holds it.
        let open = settings.read(cx).prefs().game.clone();
        Self {
            _listing: listen(&registry, cx),
            _imports: imports::listen(&registry, cx),
            registry,
            settings,
            engines,
            holds: Holds::default(),
            paths: paths.clone(),
            picked: Picked::load(paths),
            links: Links::maps(paths),
            selections: Selections::load(paths),
            imports: Vec::new(),
            kinds: Vec::new(),
            importing: None,
            list: None,
            catalog_failure: None,
            open,
            browsed: None,
            wanted: None,
            shown_as: None,
            _browsing: None,
            scan_seq: 0,
            scanned: false,
            catalog_ready: false,
            catalog_asked: Instant::now(),
            adding: Vec::new(),
            picking: HashMap::new(),
        }
    }

    fn ask_again(&mut self, cx: &mut Context<Self>) {
        if !self.catalog_ready || self.catalog_failure.is_some() || self.catalog_asked.elapsed() < ASK_AGAIN {
            return;
        }
        self.catalog_asked = Instant::now();
        self._listing = refresh(&self.registry, cx);
    }

    /// Lists anew after the source's caches were cleared; a browsed game goes with its catalog.
    pub fn reload(&mut self, cx: &mut Context<Self>) {
        self.list = None;
        self.relist(cx);
    }

    /// Lists again over the list shown: a source came or went.
    fn relist(&mut self, cx: &mut Context<Self>) {
        self.scanned = false;
        self.catalog_ready = false;
        self.catalog_failure = None;
        self.catalog_asked = Instant::now();
        self._listing = listen(&self.registry, cx);
        if self.stop_browsing() {
            cx.emit(LibraryEvent::Opened);
        }
        rows_changed(cx);
    }

    /// Drops the browsed game and the browse under way; `true` when one was shown.
    fn stop_browsing(&mut self) -> bool {
        (self.wanted, self.shown_as, self._browsing) = (None, None, None);
        self.browsed.take().is_some()
    }

    pub fn list(&self) -> Option<&listing::Library> {
        self.list.as_ref()
    }

    /// Why the catalog could not be read; none without a source of one.
    pub fn catalog_failure(&self) -> Option<&Failure> {
        self.catalog_failure.as_ref().filter(|_| !self.no_catalog())
    }

    /// The engines, as the list was last resolved against them: a switch relinks and notifies.
    pub fn engines<'a>(&self, cx: &'a App) -> &'a Engines {
        self.engines.read(cx)
    }

    /// What the runs hold, written by them.
    pub fn holds(&self) -> &Holds {
        &self.holds
    }

    /// No source has a catalog: the games are the launchers' alone.
    pub fn no_catalog(&self) -> bool {
        self.catalog_failure.as_ref().is_some_and(|failure| failure.kind == FailureKind::Unsupported)
    }

    pub fn games(&self) -> &[Arc<Game>] {
        self.list.as_ref().map_or(&[], listing::Library::games)
    }

    pub fn game(&self, id: &GameId) -> Option<&Arc<Game>> {
        self.list.as_ref()?.game(id)
    }

    /// Only a live launcher scan can commit migrations.
    pub fn scanned(&self) -> Option<&listing::Library> {
        self.list.as_ref().filter(|_| self.scanned)
    }

    /// A catalog refresh can still split a folder-only match into several games.
    pub fn hosted(&self, exe: &Path) -> Option<Vec<GameId>> {
        self.scanned().filter(|_| self.catalog_ready).map(|list| list.games_of(exe))
    }

    /// The listed game the catalog record `record` shows in, else one that holds it.
    pub fn row_of(&self, record: &Ref) -> Option<&GameId> {
        self.list.as_ref()?.row_of(record)
    }

    /// The open game's id; before the list comes, the one open at the last start.
    pub fn open_id(&self) -> Option<&GameId> {
        self.browsed.as_ref().map(|game| &game.id).or(self.open.as_ref())
    }

    /// The open game: a listed one, or a catalog game the user browses.
    pub fn opened(&self) -> Option<&Arc<Game>> {
        self.browsed.as_ref().or_else(|| self.game(self.open.as_ref()?))
    }

    /// The user opens a listed game: it is open at the next start too.
    pub fn open(&mut self, id: GameId, cx: &mut Context<Self>) {
        self.stop_browsing();
        self.keep_open(id, cx);
        cx.emit(LibraryEvent::Opened);
        cx.notify();
    }

    fn keep_open(&mut self, id: GameId, cx: &mut Context<Self>) {
        self.settings.update(cx, |settings, cx| settings.edit(|prefs| prefs.game = Some(id.clone()), cx));
        self.open = Some(id);
    }

    /// Opens the catalog record `record`, a listed game as it is, else shown as `shown_as` (a starred install that is
    /// gone) or itself. Not kept: the next start opens the last listed game.
    pub fn browse(&mut self, record: Ref, shown_as: Option<GameId>, cx: &mut Context<Self>) {
        let listed = match &shown_as {
            Some(id) => self.game(id).map(|game| game.id.clone()),
            None => self.row_of(&record).cloned(),
        };
        if let Some(id) = listed {
            return self.open(id, cx);
        }
        self.shown_as = shown_as;
        self.load_browsed(record, true, cx);
    }

    /// Makes the catalog game `record` off the UI thread, then shows it: `Opened` when it `opens`, else `Switched` (a
    /// new copy of the one shown); one gone from the catalog gives the listed game back. Only the latest lands: an
    /// open, another browse or a list of a new catalog drops it.
    fn load_browsed(&mut self, record: Ref, opens: bool, cx: &mut Context<Self>) {
        let Some(list) = &self.list else { return };
        let (catalog, paths, asked) = (list.catalog.clone(), self.paths.clone(), record.clone());
        let shown_as = self.shown_as.clone().unwrap_or_else(|| GameId::record(&record));
        self.wanted = Some((record, opens));
        self._browsing = Some(cx.spawn(async move |library, cx| {
            let game = unblock(move || listing::browse(&catalog, &asked, shown_as, &paths)).await;
            library
                .update(cx, |library, cx| {
                    let event = if opens || game.is_none() { LibraryEvent::Opened } else { LibraryEvent::Switched };
                    (library.browsed, library.wanted) = (game.map(Arc::new), None);
                    cx.emit(event);
                    cx.notify();
                })
                .ok();
        }));
    }

    /// The title the user linked `id` to, whether its source is there or not.
    pub fn link(&self, id: &GameId) -> Option<Ref> {
        self.links.get(id)
    }

    pub fn set_link(&mut self, id: &GameId, title: &Ref, cx: &mut Context<Self>) {
        self.links.set(id, title);
        cx.emit(LibraryEvent::Linked);
        cx.notify();
    }

    /// The user takes the link away: the game's maps are matched by store id again.
    pub fn unlink(&mut self, id: &GameId, cx: &mut Context<Self>) {
        if self.links.clear(id) {
            cx.emit(LibraryEvent::Linked);
            cx.notify();
        }
    }

    /// The catalog and the games `exe` may belong to; no catalog, none.
    pub fn find(&self, exe: PathBuf, cx: &mut Context<Self>) -> Task<Found> {
        // The list's own copy: a second one is megabytes. None before there is a catalog, or once its source went.
        let listed = self.scanned().map(|list| list.catalog.clone()).filter(|games| !games.is_empty());
        let registry = self.registry.clone();
        cx.spawn(async move |_, _| {
            let games = match listed {
                Some(games) => games,
                None => Arc::new(catalog(registry.as_ref()).await.unwrap_or_default()),
            };
            unblock(move || {
                let (owners, named) = (sources::owners(&games, &exe), sources::own_name(&exe));
                Found { exe, games, owners, named }
            })
            .await
        })
    }

    /// Adds `games[at]` with its executable and opens it; a listed game takes it as its source. No `at`: a game of its
    /// own, with no record. Its id once it is listed and open.
    pub fn add(&mut self, exe: PathBuf, games: Arc<Vec<model::Game>>, at: Option<usize>, cx: &mut Context<Self>) -> Task<Option<GameId>> {
        let record = at.map(|at| &sources::edition(&games, at, &exe).id);
        let row = self.added(&exe, &games, at.as_slice()).or_else(|| self.row_of(record?).cloned());
        if let Some(row) = row {
            self.reopen(row.clone(), exe, record, cx);
            return Task::ready(Some(row));
        }
        let id = at.map_or_else(|| GameId::exe(&exe), |at| sources::added(&games, at, &exe));
        self.picked.set(&id, exe, record);
        let (told, landed) = oneshot::channel();
        self.adding.push((id, told));
        // A newer scan may take this one's place: whichever lands tells.
        cx.spawn(async move |library, cx| rescan(&library, games, cx).await).detach();
        cx.spawn(async move |_, _| landed.await.ok().flatten())
    }

    /// A scan with every pick landed: the games added before it open, and their adds learn whether their file was there.
    fn landed(&mut self, cx: &mut Context<Self>) {
        let adding = mem::take(&mut self.adding);
        let mut several = false;
        for (id, _) in &adding {
            several |= self.list.as_ref().is_some_and(|list| list.added(id, &mut self.selections));
        }
        if several {
            self.relink(cx);
        }
        for (id, told) in adding {
            let listed = self.game(&id).is_some();
            if listed {
                self.open(id.clone(), cx);
            }
            told.send(listed.then_some(id)).ok();
        }
    }

    /// Adds `exe` as the catalog record `record` of the list shown now: a list made meanwhile may hold it elsewhere.
    pub fn add_as(&mut self, exe: PathBuf, record: &Ref, cx: &mut Context<Self>) {
        let Some(list) = &self.list else { return };
        let Some(at) = list.catalog.iter().position(|game| game.id == *record) else { return };
        let games = list.catalog.clone();
        self.add(exe, games, Some(at), cx).detach();
    }
}
