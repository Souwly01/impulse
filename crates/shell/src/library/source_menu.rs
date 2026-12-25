//! The hero's `⋯`: where the open game runs from, its trainers and settings.

use client::{
    Load,
    library::{
        Game, GameId,
        sources::{Entry, GAME_SETTINGS, Source, entries},
    },
};
use gpui_kit::{App, Entity, SharedString, Window};
use i18n::{Arg, Key};
use model::TrainerVersion;
use tweak_ui::widgets::Item;

use super::{GamePicker, Library, importing::import, picker::pick_exe, tables::remove_from_game};
use crate::ui::{
    assets::Icon,
    key,
    text::{t, text, tf},
};

/// The rows in display order; where the engine's group starts, unless a run holds the game.
pub struct SourceMenu {
    rows: Vec<Entry>,
    pub engine: Option<usize>,
}

impl SourceMenu {
    pub fn has(&self, entry: &Entry) -> bool {
        self.rows.contains(entry)
    }

    /// What each row does, its caption and icon. `hidden`: the game is off the list, so its row puts it back.
    pub fn rows(self, hidden: bool, cx: &App) -> impl Iterator<Item = (Entry, SharedString, &'static str)> {
        self.rows.into_iter().map(move |entry| {
            let (caption, icon) = option(&entry, hidden, cx);
            (entry, caption, icon)
        })
    }
}

pub fn source_options(library: &Library, game: &Game, held: bool) -> SourceMenu {
    if held && library.held(&game.id) {
        return SourceMenu { rows: GAME_SETTINGS.into(), engine: None };
    }
    let import =
        game.engine.as_ref().and_then(|engine| library.import_kind(engine)).map(|(source, kind)| (source.clone(), kind.name.clone()));
    let (mut rows, engine) = entries(game, import);
    if held {
        rows.drain(..engine - GAME_SETTINGS.len());
        return SourceMenu { rows, engine: None };
    }
    SourceMenu { rows, engine: Some(engine) }
}

/// The caption and icon of the command that hides a game, or shows a `hidden` one.
pub fn hide_face(hidden: bool) -> (Key, &'static str) {
    if hidden { (key::PAGE_UNHIDE, Icon::Eye.path()) } else { (key::PAGE_HIDE, Icon::EyeOff.path()) }
}

fn option(entry: &Entry, hidden: bool, cx: &App) -> (SharedString, &'static str) {
    match entry {
        Entry::Source => (t(cx, key::PAGE_GAME_SOURCE), Icon::Drive.path()),
        Entry::Process => (t(cx, key::PAGE_PROCESS), Icon::Crosshair.path()),
        Entry::Trainer => (t(cx, key::LIBRARY_SOURCE_TRAINER), Icon::Replace.path()),
        Entry::OwnTrainer => (t(cx, key::LIBRARY_SOURCE_OWN_TRAINER), Icon::Undo.path()),
        Entry::Import(_, name) => (tf(cx, key::LIBRARY_SOURCE_IMPORT, &[("name", Arg::Str(&text(cx, name)))]), Icon::FileImport.path()),
        Entry::Unimport => (t(cx, key::PAGE_TABLE_REMOVE), Icon::Minus.path()),
        Entry::Version => (t(cx, key::LIBRARY_SOURCE_VERSION), Icon::Clock.path()),
        Entry::Overlay => (t(cx, key::PAGE_OVERLAY_MODE), Icon::Layers.path()),
        Entry::Hotkeys => (t(cx, key::PAGE_HOTKEYS), Icon::Keyboard.path()),
        Entry::Hide => {
            let (caption, icon) = hide_face(hidden);
            (t(cx, caption), icon)
        }
    }
}

/// What a row of Game source does.
#[derive(Clone)]
pub enum SourcePick {
    Use(Source),
    /// Asks for the user's own executable.
    Exe,
    Forget,
}

/// The rows beside Game source, each with its place on the disk under the pointer, and what is in use. `run` does a pick.
pub fn source_items<R: Fn(&mut Window, &mut App) + 'static>(
    library: &Library,
    game: &Game,
    run: impl Fn(SourcePick) -> R,
    cx: &App,
) -> (Vec<Item>, Option<SharedString>) {
    let sources = library.list().map(|list| list.sources(game)).unwrap_or_default();
    let used = match game.install_in_use().is_some_and(|install| install.origin.is_picked()) {
        true => Some(t(cx, key::LIBRARY_SOURCE_OWN)),
        false => sources.iter().find(|source| source.current).map(|source| source.name.clone().into()),
    };
    let first = sources.iter().position(|source| source.own);
    let (pick, glyph) = match first {
        Some(_) => (key::LIBRARY_SOURCE_CHANGE, Icon::Edit),
        None => (key::LIBRARY_SOURCE_ADD, Icon::FilePlus),
    };
    let head = |item: Item, starts: bool| if starts { item.group(t(cx, key::LIBRARY_SOURCE_OWN)) } else { item };
    let pick = head(Item::new(t(cx, pick)).icon(glyph.path()), first.is_none()).on_pick(run(SourcePick::Exe));
    let row = |(at, source): (usize, Source)| {
        let own = source.own;
        let item = Item::new(source.name.clone())
            .icon(source.icon.unwrap_or(if own { Icon::File.path() } else { Icon::Drive.path() }))
            .current(source.current)
            .on_pick(run(SourcePick::Use(source.clone())))
            .act(Icon::Folder.path(), t(cx, key::LIBRARY_SOURCE_SHOW), move |_, cx| show(&source, cx));
        let item = if own { item.act(Icon::Close.path(), t(cx, key::LIBRARY_SOURCE_REMOVE), run(SourcePick::Forget)) } else { item };
        head(item, first == Some(at))
    };
    (sources.into_iter().enumerate().map(row).chain([pick]).collect(), used)
}

/// Its executable selected in its folder; with none there, the folder alone.
fn show(source: &Source, cx: &App) {
    match source.exes.iter().find(|exe| exe.is_file()) {
        Some(exe) => cx.reveal_path(exe),
        None if source.folder.is_dir() => cx.open_with_system(&source.folder),
        None => {}
    }
}

/// A Version row: its date, then its mod count.
type Release = (SharedString, Option<SharedString>);

/// Only a release matching the displayed sheet can supply the Version menu's check and caption.
pub fn version_rows(
    releases: Option<&Load<Vec<TrainerVersion>>>,
    shown: Option<&str>,
    cx: &App,
) -> (Vec<Release>, Option<usize>, Option<SharedString>) {
    let note = |key| (vec![(t(cx, key), None)], None, None);
    match releases {
        None | Some(Load::Pending) => note(key::LIBRARY_VERSION_LOADING),
        Some(Load::Failed(_)) => note(key::LIBRARY_VERSION_NONE),
        Some(Load::Ready(releases)) if releases.is_empty() => note(key::LIBRARY_VERSION_NONE),
        Some(Load::Ready(releases)) => {
            let mut current = None;
            let mut caption = None;
            let mut rows = Vec::with_capacity(releases.len());
            for (at, release) in releases.iter().enumerate() {
                let day = release.released.as_deref().map(|date| date.get(..10).unwrap_or(date)).filter(|day| !day.is_empty());
                let label = match (at, day) {
                    (0, Some(day)) => tf(cx, key::LIBRARY_VERSION_NEWEST, &[("date", Arg::Str(day))]),
                    (0, None) => t(cx, key::LIBRARY_VERSION_CURRENT_LATEST),
                    (_, Some(day)) => day.into(),
                    (_, None) => t(cx, key::LIBRARY_VERSION_UNDATED),
                };
                rows.push((label, Some(tf(cx, key::TRAINER_MODS, &[("count", Arg::Num(release.cheats.into()))]))));
                if current.is_none() && Some(release.id.as_str()) == shown {
                    current = Some(at);
                    caption = match at {
                        0 => Some(t(cx, key::LIBRARY_VERSION_CURRENT_LATEST)),
                        _ => day.map(SharedString::from),
                    };
                }
            }
            (rows, current, caption)
        }
    }
}

/// Does `pick` for the game `id`.
pub fn pick_source(library: &Entity<Library>, id: &GameId, pick: SourcePick, cx: &mut App) {
    match pick {
        SourcePick::Use(source) => library.update(cx, |library, cx| {
            if source.game != *id {
                library.open(source.game.clone(), cx);
            }
            library.use_source(&source.game, source.other, source.edition.as_deref(), cx);
        }),
        SourcePick::Exe => {
            let (exe, library, id) = (pick_exe(cx), library.downgrade(), id.clone());
            cx.spawn(async move |cx| {
                if let Some(exe) = exe.await {
                    library.update(cx, |library, cx| library.pick(id, exe, None, cx)).ok();
                }
            })
            .detach();
        }
        SourcePick::Forget => library.update(cx, |library, cx| library.forget(id, cx)),
    }
}

/// Does `entry` of the engine's group for the game `id`.
pub fn pick_entry(library: &Entity<Library>, picker: &Entity<GamePicker>, id: GameId, entry: Entry, window: &mut Window, cx: &mut App) {
    match entry {
        Entry::Trainer => picker.update(cx, |picker, cx| picker.trainer(&id, window, cx)),
        Entry::OwnTrainer => {
            library.update(cx, |library, cx| library.set_trainer(&id, None, cx));
        }
        Entry::Import(source, _) => import(library, Some(id), source, None, cx),
        Entry::Unimport => {
            let trainer = library.read(cx).game(&id).and_then(|game| Some(game.trainer_from()?.offer.id.clone()));
            if let Some(trainer) = trainer {
                remove_from_game(library, &id, &trainer, window, cx);
            }
        }
        Entry::Source | Entry::Process | Entry::Version | Entry::Overlay | Entry::Hotkeys | Entry::Hide => {}
    }
}
