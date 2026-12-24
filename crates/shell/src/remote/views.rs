//! The panel's views, made from the owners' state once per burst of changes; each goes out only when it changed.

use std::{
    collections::HashMap,
    mem,
    ops::BitOr,
    sync::Arc,
    time::{Instant, SystemTime, UNIX_EPOCH},
};

use client::{
    Load,
    api::{self, CheatRow, Collection, Control, Game, PanelScript, RunState, Section, View},
    bindings,
    trainer::{PINNED, PanelLine as Line, Sheet},
};
use gpui_kit::{App, Context, Entity, Subscription};
use i18n::{Arg, Key, Language};

use super::{Handles, Remote, State};
use crate::{
    cheats::{kinds_of, section},
    library::Library,
    run::{Blocked, ReadLease, ReadingsChanged, Runs, State as Play},
    trainer::Trainers,
    ui::{
        key,
        text::{Texts, failed, t, text, tf, why},
    },
};

/// Which views may have changed.
#[derive(Clone, Copy, Default, PartialEq)]
pub struct Dirty(u16);

impl Dirty {
    pub const LIBRARY: Self = Self(1);
    pub const TRAINER: Self = Self(2);
    pub const RUN: Self = Self(4);
    pub const VALUES: Self = Self(8);
    pub const LOCALE: Self = Self(16);
    pub const THEME: Self = Self(32);
    pub const MAP: Self = Self(64);
    /// The watches' own lists.
    pub const LISTS: Self = Self(128);
    pub const PLAYER: Self = Self(256);
    pub const COLLECTIONS: Self = Self(512);
    pub const ALL: Self = Self(1023);

    pub(super) fn has(self, other: Self) -> bool {
        self.0 & other.0 != 0
    }
}

impl BitOr for Dirty {
    type Output = Self;

    fn bitor(self, other: Self) -> Self {
        Self(self.0 | other.0)
    }
}

/// The last of each view sent.
#[derive(Default)]
pub struct Shown {
    theme: Option<View>,
    locale: Option<View>,
    library: Option<View>,
    trainer: Option<View>,
    collections: Option<View>,
    values: Option<View>,
    run: Option<View>,
    engines: Option<View>,
    owner: Option<Owner>,
    attempt: u32,
    sheet: u32,
    /// When the live run started, in Unix seconds: made once, so the panel's clock never jitters.
    since: Option<u64>,
    /// The game's values, read while a phone is there to show them.
    reading: Option<(ReadLease, Subscription)>,
}

#[derive(PartialEq)]
struct Owner {
    game: client::library::GameId,
    engine: Option<model::EngineId>,
    copy: Option<client::trainer::SheetId>,
    run: Option<crate::run::RunId>,
    since: Option<Instant>,
}

impl Owner {
    fn current(library: &Library, trainers: &Trainers, runs: &Runs, cx: &App) -> Option<Self> {
        let game = listed_open(library)?;
        Some(Self {
            game: game.id.clone(),
            engine: game.engine.clone(),
            copy: trainers.sheet(&game.id).map(|s| s.id),
            run: runs.selected_id(&game.id, cx),
            since: runs.since(),
        })
    }
}

impl Shown {
    pub(super) fn matches(&self, sheet: u32, remote: &Remote, cx: &App) -> bool {
        let current = Owner::current(remote.library.read(cx), remote.trainers.read(cx), remote.runs.read(cx), cx);
        self.accepts(sheet, current)
    }

    fn accepts(&self, sheet: u32, current: Option<Owner>) -> bool {
        self.trainer.is_some() && self.sheet == sheet && current.is_some() && self.owner == current
    }

    pub(super) fn stopping(&self, handle: u32, remote: &Remote, cx: &App) -> Option<crate::run::RunId> {
        if handle != self.attempt || !self.matches(self.sheet, remote, cx) {
            return None;
        }
        self.owner.as_ref()?.run
    }

    pub(super) fn offers_font(&self, id: u32) -> bool {
        matches!(&self.theme, Some(View::Theme { fonts, .. }) if fonts.iter().any(|face| face.id == id))
    }

    /// Another sheet came: its view takes a new generation even if it looks the same, as an index may name another
    /// cheat now.
    pub(super) fn renew(&mut self) {
        self.trainer = None;
    }
}

impl Remote {
    /// Marks views to make again; a burst of changes makes them once, after the current update.
    pub(super) fn touch(&mut self, dirty: Dirty, cx: &mut Context<Self>) {
        let State::On(on) = &mut self.state else { return };
        let idle = on.dirty == Dirty::default();
        on.dirty = on.dirty | dirty;
        if idle {
            let remote = cx.weak_entity();
            cx.defer(move |cx| drop(remote.update(cx, |remote, cx| remote.publish(cx))));
        }
    }

    fn publish(&mut self, cx: &mut Context<Self>) {
        if let State::On(on) = &self.state
            && on.dirty.has(Dirty::MAP | Dirty::LIBRARY)
        {
            self.publish_map(cx);
        }
        if let State::On(on) = &self.state
            && on.dirty.has(Dirty::MAP | Dirty::LISTS)
        {
            self.publish_lists(cx);
        }
        if let State::On(on) = &self.state
            && on.dirty.has(Dirty::PLAYER | Dirty::LISTS | Dirty::MAP | Dirty::RUN)
        {
            self.publish_player(cx);
        }
        let Self { state: State::On(on), handles, library, trainers, runs, .. } = self else { return };
        let (dirty, views, shown) = (mem::take(&mut on.dirty), &on.views, &mut on.shown);
        let send = |kept: &mut Option<View>, view: View| {
            if kept.as_ref() != Some(&view) {
                views.publish(&view);
                *kept = Some(view);
            }
        };
        if dirty.has(Dirty::THEME) {
            send(&mut shown.theme, theme(cx));
        }
        if dirty.has(Dirty::LOCALE) {
            send(&mut shown.locale, locale(cx));
        }
        if dirty.has(Dirty::LIBRARY) {
            send(&mut shown.library, games(handles, library, trainers, runs, cx));
        }
        if dirty.has(Dirty::TRAINER | Dirty::RUN) {
            let owner = Owner::current(library.read(cx), trainers.read(cx), runs.read(cx), cx);
            if shown.owner != owner {
                shown.attempt += 1;
                shown.owner = owner;
                shown.renew();
            }
            let mut view = trainer(shown.sheet, handles, library, trainers, cx);
            if shown.trainer.as_ref() != Some(&view) {
                shown.sheet += 1;
                if let View::Trainer { sheet, .. } = &mut view {
                    *sheet = shown.sheet;
                }
                views.publish(&view);
                shown.trainer = Some(view);
            }
            let game = library.read(cx).open_id().filter(|_| views.connected());
            let readout = game.and_then(|game| runs.read(cx).readout(game, cx)).cloned();
            shown.reading = readout.map(|readout| {
                let lease = readout.update(cx, |readout, cx| readout.lease(cx));
                (lease, cx.subscribe(&readout, |remote, _, _: &ReadingsChanged, cx| remote.touch(Dirty::VALUES, cx)))
            });
        }
        if dirty.has(Dirty::TRAINER | Dirty::RUN | Dirty::COLLECTIONS) {
            send(&mut shown.collections, collections(shown.sheet, library, trainers, cx));
        }
        if dirty.has(Dirty::TRAINER | Dirty::RUN | Dirty::VALUES) {
            let view = values(shown.sheet, library, trainers, runs, cx);
            send(&mut shown.values, view);
        }
        if dirty.has(Dirty::TRAINER | Dirty::RUN) {
            let view = run(handles, library.read(cx), runs.read(cx), shown, cx);
            send(&mut shown.run, view);
            send(&mut shown.engines, engines(shown.sheet, handles, library.read(cx), runs.read(cx), cx));
        }
    }
}

/// The window's theme with no backdrop: the panel's page has no stage behind a face, so a blur only costs a phone.
fn theme(cx: &App) -> View {
    let mut theme = tweak_ui::look::theme(cx);
    let material = &mut theme.material;
    for face in [&mut material.panel, &mut material.pop, &mut material.bar] {
        face.backdrop = None;
    }
    let fonts = cx.global::<crate::ui::fonts::Fonts>().for_theme(&theme);
    View::Theme { vars: tweak_theme::css(&theme), fonts }
}

fn locale(cx: &App) -> View {
    let texts = cx.global::<Texts>();
    let language = texts.language();
    View::Locale { tag: language.tag.to_owned(), layers: texts.panel_layers().to_vec(), script: script(language) }
}

/// The panel picks its font stack by this, never by a desktop font's name.
fn script(language: Language) -> PanelScript {
    match language.tag {
        "ja" => PanelScript::Ja,
        "zh-TW" => PanelScript::CjkTc,
        "zh-CN" => PanelScript::CjkSc,
        _ => PanelScript::Default,
    }
}

fn games(handles: &mut Handles, library: &Entity<Library>, trainers: &Entity<Trainers>, runs: &Entity<Runs>, cx: &App) -> View {
    let (library, trainers, runs) = (library.read(cx), trainers.read(cx), runs.read(cx));
    let games = library.games().iter().map(|game| {
        let profile = trainers.game_profile(&game.id);
        Game {
            game: handles.of(&game.id),
            name: game.name.to_string(),
            favorite: profile.favorite,
            hidden: profile.hidden,
            open: library.open_id() == Some(&game.id),
            live: runs.live_game() == Some(&game.id),
            blocked: runs.blocked(game, cx).map(|reason| t(cx, blocked(reason)).to_string()),
            art: game.thumbnail.is_some(),
        }
    });
    View::Library { games: games.collect() }
}

fn blocked(reason: Blocked) -> Key {
    match reason {
        Blocked::Busy => key::REMOTE_START_BUSY,
        Blocked::Incompatible => key::RUN_INCOMPATIBLE,
        Blocked::MustStartFirst => key::RUN_FIRST_ONLY,
        Blocked::NotInstalled => key::REMOTE_START_NOT_INSTALLED,
        Blocked::NoLauncher => key::RUN_NEEDS_LAUNCH,
        Blocked::NoTrainer => key::REMOTE_START_NO_TRAINER,
        Blocked::NotRunning => key::REMOTE_START_NOT_RUNNING,
    }
}

/// The open game's trainer as the panel shows it.
fn trainer(generation: u32, handles: &mut Handles, library: &Entity<Library>, trainers: &Entity<Trainers>, cx: &App) -> View {
    let Some(game) = listed_open(library.read(cx)) else {
        return View::Trainer { sheet: generation, game: None, profile: None, trainer: api::Sheet::None };
    };
    let trainers = trainers.read(cx);
    let sheet = match trainers.get(&game.id) {
        Some(Load::Ready(sheet)) => ready(sheet, cx),
        Some(Load::Failed(failure)) => api::Sheet::Failed { why: failed(cx, key::CHEATS_FAILED_BODY, failure).to_string() },
        Some(Load::Pending) => api::Sheet::Pending,
        None if trainers.is_loading(&game.id) => api::Sheet::Pending,
        None => api::Sheet::None,
    };
    let profile = trainers.sheet(&game.id).map(profile_of);
    View::Trainer { sheet: generation, game: Some(handles.of(&game.id)), profile, trainer: sheet }
}

/// The same after a restart of the app: a page left open keeps a choice for it.
fn profile_of(sheet: &Sheet) -> u32 {
    gpui_kit::hash(&sheet.trainer) as u32
}

fn collections(generation: u32, library: &Entity<Library>, trainers: &Entity<Trainers>, cx: &App) -> View {
    let trainers = trainers.read(cx);
    let open = listed_open(library.read(cx)).and_then(|game| Some((trainers.trainer_profile(&game.id), trainers.sheet(&game.id)?)));
    let Some((profile, sheet)) = open else {
        return View::Collections { sheet: generation, profile: None, collections: vec![] };
    };
    let places = if profile.collections.is_empty() { HashMap::new() } else { sheet.places() };
    let collections = profile.collections.iter().map(|kept| Collection {
        id: kept.id,
        name: kept.name.clone(),
        icon: kept.icon.clone(),
        color: kept.color,
        mods: kept.members().filter_map(|id| Some((*places.get(id)? as u32, kept.mods.get(id).copied()))).collect(),
    });
    let collections = collections.collect();
    View::Collections { sheet: generation, profile: Some(profile_of(sheet)), collections }
}

/// The open game while it is listed: a catalog game the desktop browses is not the panel's.
pub(super) fn listed_open(library: &Library) -> Option<&Arc<client::library::Game>> {
    library.open_id().and_then(|id| library.game(id))
}

fn ready(sheet: &Sheet, cx: &App) -> api::Sheet {
    let worded = |said: Option<&model::Text>| said.map(|said| text(cx, said).to_string());
    let index = |at: usize| at as u32;
    let cheats: Vec<CheatRow> = (sheet.cheats().iter().enumerate())
        .map(|(at, cheat)| CheatRow {
            name: cheat.name.clone(),
            description: cheat.description.clone(),
            instructions: cheat.instructions.clone(),
            pinned: sheet.pinned.contains(&at) && sheet.panel_pinnable(at),
            pinnable: sheet.panel_pinnable(at),
            keys: bindings::bound_caps(cheat.kind, &sheet.hotkeys[at]),
            control: Control::of(cheat),
            parent: sheet.parent(at).map(index),
            depth: index(sheet.depth(at)),
            actions: sheet.actions(at).map(index).collect(),
            label: worded(cheat.shown.action.as_ref().map(|(_, label)| label)),
        })
        .collect();
    let mut sections: Vec<Section> = Vec::new();
    // The panel is its own view: it folds its own and hides no section.
    for line in sheet.whole() {
        let line = match line {
            Line::Section { id, first, .. } => {
                let name = if id == PINNED { t(cx, key::CHEATS_PINNED) } else { section(&sheet.cheats()[first], cx) };
                sections.push(Section { pinned: id == PINNED, key: id, name: name.to_string(), lines: Vec::new() });
                continue;
            }
            Line::Group { id, name, level, .. } => api::Line::Group { key: id, name, level: index(level) },
            Line::Unsupported { id, level, rows, .. } => {
                let said: Vec<_> =
                    rows.iter().filter_map(|&at| sheet.cheats()[at].shown.unsupported.as_ref()).map(|said| text(cx, said)).collect();
                let kinds = kinds_of(said.iter().map(|said| &**said));
                api::Line::Unsupported { key: id, level: index(level), kinds, cheats: rows.into_iter().map(index).collect() }
            }
            Line::Row { index: at, level, .. } => api::Line::Row { cheat: index(at), level: index(level) },
        };
        sections.last_mut().expect("a line is in a section").lines.push(line);
    }
    api::Sheet::Ready { sections, cheats }
}

/// The open game's values, the run's one-time writes taken and its refusals.
fn values(sheet: u32, library: &Entity<Library>, trainers: &Entity<Trainers>, runs: &Entity<Runs>, cx: &App) -> View {
    let open = listed_open(library.read(cx)).and_then(|g| Some((&g.id, trainers.read(cx).sheet(&g.id)?)));
    let Some((game, open)) = open else {
        return View::Values {
            sheet,
            values: vec![],
            waits: vec![],
            sent: vec![],
            refused: vec![],
            reported: vec![],
            can_reset: false,
            collection: None,
        };
    };
    let readout = runs.read(cx).readout(game, cx).map(|r| r.read(cx));
    let values = open.values.clone();
    let mut waits = Vec::with_capacity(values.len());
    let (mut sent, mut reported) = (Vec::new(), Vec::new());
    let mut active = false;
    for at in 0..values.len() {
        waits.push(open.waits(at));
        active |= open.is_live(at);
        if let Some(value) = open.sent(at) {
            sent.push((at as u32, value));
        }
        if let Some(value) = readout.and_then(|r| r.value(at)).and_then(|v| open.reported(at, v)) {
            reported.push((at as u32, value));
        }
    }
    let mut refused: Vec<(u32, String)> =
        (runs.read(cx).refusals(game, cx).into_iter().flatten()).map(|(&at, failure)| (at as u32, why(cx, failure).to_string())).collect();
    refused.sort_unstable_by_key(|(at, _)| *at);
    let collection = open.activated().filter(|_| runs.read(cx).is_live(game, cx)).map(|active| active.collection);
    View::Values { sheet, values, waits, sent, refused, reported, can_reset: active && open.can_reset(), collection }
}

fn engines(sheet: u32, handles: &mut Handles, library: &Library, runs: &Runs, cx: &App) -> View {
    let Some(game) = listed_open(library) else {
        return View::Engines { sheet, game: None, tabs: vec![], chosen: 0 };
    };
    let (choices, chosen) = library.engines(cx).choices(game).unwrap_or_default();
    let tabs = choices
        .into_iter()
        .map(|engine| {
            let at = handles.engines.iter().position(|id| id == &engine.id).unwrap_or_else(|| {
                handles.engines.push(engine.id.clone());
                handles.engines.len() - 1
            });
            let badge = game
                .offer_for(&engine.id)
                .map_or_else(|| t(cx, key::PAGE_TAB_NONE), |offer| tf(cx, key::PAGE_TAB_MODS, &[("count", Arg::Num(offer.cheats.into()))]));
            api::EngineTab {
                engine: at as u32,
                name: text(cx, &engine.name).to_string(),
                badge: badge.to_string(),
                live: runs.live_on(&game.id, &engine.id),
            }
        })
        .collect();
    View::Engines { sheet, game: Some(handles.of(&game.id)), tabs, chosen: chosen as u32 }
}

fn run(handles: &mut Handles, library: &Library, runs: &Runs, shown: &mut Shown, cx: &App) -> View {
    let open = listed_open(library);
    let game = open.map(|game| &game.id);
    let (state, reason) = match game.map(|game| (runs.state(game, cx), runs.ended_by_itself(game, cx).is_some())) {
        Some((Play::Starting(_), _)) => (RunState::Starting, None),
        Some((Play::Live, _)) => (RunState::Live, None),
        Some((Play::Stopping, _)) => (RunState::Stopping, None),
        // Its trainer may have left mods on.
        Some((Play::Failed(error), true)) => (RunState::Failed, Some(tf(cx, key::REMOTE_RUN_ENDED, &[("why", Arg::Str(&why(cx, error)))]))),
        Some((Play::Failed(error), false)) => (RunState::Failed, Some(why(cx, error))),
        _ => (RunState::Idle, None),
    };
    let reason = reason.map(|reason| reason.to_string());
    shown.since = runs.since().map(|live| shown.since.unwrap_or_else(|| unix(live)));
    let since = shown.since.filter(|_| game == runs.live_game());
    let run = shown.owner.as_ref().and_then(|o| o.run).map(|_| shown.attempt);
    let conflict = (runs.needs_warning() && open.is_some_and(|game| runs.can_start(game, cx))).then(|| api::Conflict {
        title: t(cx, key::RUN_CONFLICT_TITLE).to_string(),
        body: t(cx, key::RUN_CONFLICT_BODY).to_string(),
        confirm: t(cx, key::RUN_ATTACH).to_string(),
    });
    View::Run { state, game: game.map(|game| handles.of(game)), sheet: shown.sheet, run, since, why: reason, conflict }
}

fn unix(instant: Instant) -> u64 {
    let then = SystemTime::now().checked_sub(instant.elapsed()).unwrap_or(UNIX_EPOCH);
    then.duration_since(UNIX_EPOCH).map_or(0, |since| since.as_secs())
}

#[cfg(test)]
mod tests {
    use client::api::PanelScript;
    use i18n::Language;

    use super::{Owner, Shown, View, script};

    #[test]
    fn a_rejoin_invalidates_the_phone_even_before_the_next_publication() {
        let since = std::time::Instant::now();
        let owner = |run| Owner {
            game: client::library::GameId::parse(r"store:steam:1@c:\g").unwrap(),
            engine: model::EngineId::new("a"),
            copy: None,
            run: Some(crate::run::RunId::test(run)),
            since: Some(since),
        };
        let mut shown = Shown {
            trainer: Some(View::Trainer { sheet: 4, game: Some(1), profile: None, trainer: client::api::Sheet::None }),
            sheet: 4,
            owner: Some(owner(1)),
            ..Shown::default()
        };
        assert!(shown.accepts(4, Some(owner(1))));
        assert!(!shown.accepts(4, Some(owner(2))));
        assert!(!shown.accepts(3, Some(owner(1))));
        shown.renew();
        assert!(!shown.accepts(4, Some(owner(1))));
    }

    #[test]
    fn the_panel_gets_a_script_by_the_language() {
        let script = |tag| script(Language::find(tag).unwrap());
        assert_eq!(script("ja"), PanelScript::Ja);
        assert_eq!(script("zh-CN"), PanelScript::CjkSc);
        assert_eq!(script("zh-TW"), PanelScript::CjkTc);
        assert_eq!(script("ru"), PanelScript::Default);
        assert_eq!(script("en"), PanelScript::Default);
    }
}
