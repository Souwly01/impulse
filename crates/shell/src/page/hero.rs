//! The open game's hero: its art and title (`banner`), and the bar of the run's button and the game's actions, which
//! stays over the pane while the page scrolls (`pinned`).

use std::{iter, sync::Arc};

use client::library::sources::Entry;
use client::{
    library::{Game, GameId},
    profile::OverlayMode,
};
use gpui_kit::{
    AnyElement, App, Context, Div, Entity, Hsla, IntoElement, Render, ScrollHandle, SharedString, Stateful, WeakEntity, Window,
    base::Align, component::h_flex, div, linear_color_stop, linear_gradient, prelude::*, px,
};
use i18n::{Arg, Key};
use tweak_ui::{
    Role, Text, tokens,
    widgets::{Edge, Item, Menu, Press, Size, Variant, WithTip, bar, icon, pressable, pressable_on_media, tabs, text},
};

use super::{list::toggle_hidden, owners::Owners};
use crate::{
    hotkeys::Hotkeys,
    library::{GamePicker, Library, LibraryEvent, SourcePick, pick_entry, pick_source, source_items, source_options, version_rows},
    overlay::{InGame, Layer, modes, overlay_hotkey},
    run::{Ask, RunEvent, Runs, process_items, run_button},
    settings::Settings,
    trainer::{Trainers, title},
    ui::{
        assets::Icon,
        key,
        menu::choices,
        redraw_on,
        text::{t, text as said, tf},
    },
};

/// The bar over the banner: the run's button and the game's actions.
pub struct Hero {
    library: Entity<Library>,
    trainers: Entity<Trainers>,
    runs: Entity<Runs>,
    ask: Entity<Ask>,
    layer: Entity<Layer>,
    picker: Entity<GamePicker>,
    settings: Entity<Settings>,
    hotkeys: Entity<Hotkeys>,
    /// The `⋯` menu is open.
    menu: bool,
    /// The bar's sideways scroll, once it is wider than the pane.
    scroll: ScrollHandle,
}

impl Hero {
    pub fn new(owners: &Owners, cx: &mut Context<Self>) -> Self {
        let Owners { library, trainers, runs, ask, layer, picker, settings, hotkeys, .. } = owners;
        redraw_on(&[library, trainers, runs, layer], cx);
        // A menu is the open game's: another game (the panel may open one) closes it.
        cx.subscribe(library, |hero, _, event: &LibraryEvent, cx| {
            if matches!(event, LibraryEvent::Opened) {
                hero.close(cx);
            }
        })
        .detach();
        cx.subscribe(runs, |hero, _, event: &RunEvent, cx| {
            if !hero.menu || !matches!(event, RunEvent::Ended | RunEvent::Failed) {
                return;
            }
            if hero.library.read(cx).opened().is_some_and(|game| game.location().is_some()) {
                hero.load_branches(false, cx);
            }
        })
        .detach();
        Self {
            library: library.clone(),
            trainers: trainers.clone(),
            runs: runs.clone(),
            ask: ask.clone(),
            layer: layer.clone(),
            picker: picker.clone(),
            settings: settings.clone(),
            hotkeys: hotkeys.clone(),
            menu: false,
            scroll: ScrollHandle::new(),
        }
    }

    pub fn close(&mut self, cx: &mut Context<Self>) {
        self.menu = false;
        cx.notify();
    }

    /// ADD GAME: GET ON each store of the title, then the executable by hand, as the catalog record open.
    fn add_game(&self, game: &Arc<Game>, cx: &Context<Self>) -> Menu {
        let caption = t(cx, key::PAGE_ADD_GAME);
        // The game's own: another one opened leaves its menu behind.
        let (id, name) = (("add-game", gpui_kit::hash(&game.id)), caption.clone());
        let trigger = move |_: bool, cx: &App| {
            pressable(id, name.clone(), Variant::Solid, Role::Accent, Size::Lg, cx)
                .child(icon(Icon::Plus.path(), 13., tokens(cx).color.accent.fg))
                .child(name.clone())
        };
        let (game, picker) = (game.clone(), self.picker.downgrade());
        let items = move |cx: &App| {
            let stores = game.stores.iter().map(|(store, link)| {
                let link = link.clone();
                let item = Item::new(tf(cx, key::PAGE_GET_ON, &[("store", Arg::Str(store.name))])).icon(store.icon);
                item.on_pick(move |_, cx| cx.open_url(&link))
            });
            let manual = Item::new(t(cx, key::PAGE_ADD_MANUALLY)).icon(Icon::FilePlus.path()).rule();
            let manual = manual.when_some(game.record_id().cloned(), |item, record| {
                item.on_pick_in(&picker, move |picker, window, cx| picker.add_to(record.clone(), window, cx))
            });
            stores.chain([manual]).collect::<Vec<_>>()
        };
        Menu::new(caption, trigger, items).align(Align::End).width(px(MENU))
    }

    /// The art lies behind the actions: an outline needs the page under it.
    fn covered(&self, game: &Game, cx: &App) -> bool {
        game.hero.is_some() && (backdrop(cx) || !self.settings.read(cx).prefs().no_banner)
    }

    /// A catalog game has ADD GAME and the star only: no run, folder or source.
    fn actions(&self, game: &Arc<Game>, cx: &Context<Self>) -> Div {
        let tk = tokens(cx);
        let covered = self.covered(game, cx);
        let running = self.runs.read(cx).live_game() == Some(&game.id);
        let favorite = self.trainers.read(cx).game_profile(&game.id).favorite;
        let id = game.id.clone();
        let star = action_icon(
            "favorite",
            t(cx, if favorite { key::PAGE_UNSTAR } else { key::PAGE_STAR }),
            if favorite { Icon::StarFill } else { Icon::Star },
            16.,
            if favorite { tk.color.accent.ink } else { tk.color.text_3 },
            covered,
            cx,
        )
        .on_press(cx.listener(move |hero, _, _, cx| {
            hero.trainers.update(cx, |trainers, cx| trainers.toggle_favorite(&id, cx));
        }))
        .tipped();
        let bar = h_flex().relative().justify_end().gap(tk.u(2.));
        let Some(location) = game.location().map(std::path::Path::to_owned) else {
            return bar.child(self.add_game(game, cx)).child(star);
        };
        let layer = self.layer.clone();
        let overlay_label = t(cx, key::PAGE_OVERLAY);
        bar.child(run_button(&self.runs, &self.ask, game, covered, cx))
            // Over the running game; the mode and the hotkey are in Settings.
            .when(running && !self.layer.read(cx).off(cx), |bar| {
                bar.child(
                    pressable_on_media(covered, "overlay", overlay_label.clone(), Variant::Outline, Role::Neutral, Size::Lg, cx)
                        .on_press(move |_, _, cx| layer.read(cx).toggle())
                        .child(icon(Icon::Layers.path(), 14., tk.color.text_1))
                        .child(overlay_label)
                        .child(text(Text::Label, overlay_hotkey(self.layer.read(cx)), cx).text_color(tk.color.text_4)),
                )
            })
            .child(star)
            .child(
                action_icon("folder", t(cx, key::PAGE_FOLDER), Icon::Folder, 15., tk.color.text_3, covered, cx)
                    .on_press(move |_, _, cx| cx.open_with_system(&location))
                    .tipped(),
            )
            .when_some(game.page.clone(), |bar, (launcher, uri)| {
                let label = tf(cx, key::PAGE_LAUNCHER, &[("launcher", Arg::Str(launcher))]);
                bar.child(
                    action_icon("launcher", label, Icon::External, 15., tk.color.text_3, covered, cx)
                        .on_press(move |_, _, cx| cx.open_url(&uri))
                        .tipped(),
                )
            })
            .child(self.more(covered, cx))
    }

    fn more(&self, covered: bool, cx: &Context<Self>) -> Menu {
        let label = t(cx, key::PAGE_SOURCE);
        let (view, opened, name) = (cx.entity(), cx.weak_entity(), label.clone());
        let trigger = move |_: bool, cx: &App| action_icon("source", name.clone(), Icon::More, 15., tokens(cx).color.text_3, covered, cx);
        Menu::new(label, trigger, move |cx: &App| view.read(cx).more_items(&view.downgrade(), cx))
            .align(Align::End)
            .width(px(MENU))
            .tipped()
            .open(self.menu, move |open, _, cx| {
                _ = opened.update(cx, |hero, cx| {
                    hero.menu = open;
                    if open && let Some(game) = hero.library.read(cx).open_id() {
                        hero.load_branches(hero.runs.read(cx).holds(game), cx);
                    }
                    cx.notify();
                });
            })
    }

    /// The Version and Process branches' rows, for those the menu has.
    fn load_branches(&self, held: bool, cx: &mut Context<Self>) {
        let library = self.library.read(cx);
        let Some(source) = library.opened().map(|game| source_options(library, game, held)) else { return };
        if source.has(&Entry::Version) {
            self.trainers.update(cx, |trainers, cx| trainers.load_releases(cx));
        }
        if source.has(&Entry::Process) {
            self.runs.update(cx, |runs, cx| runs.read_programs(cx));
        }
    }

    /// The game's group, then its engine's. A live game locks its install, not the other engines' trainer choices.
    fn more_items(&self, view: &WeakEntity<Self>, cx: &App) -> Vec<Item> {
        let library = self.library.read(cx);
        let Some(game) = library.opened() else { return Vec::new() };
        let profile = self.trainers.read(cx).game_profile(&game.id);
        let source = source_options(library, game, self.runs.read(cx).holds(&game.id));
        let engine = source.engine;
        let engines = library.engines(cx);
        let engine_name = engines.list().iter().find(|(on, _)| Some(&on.id) == game.engine.as_ref()).map(|(on, _)| said(cx, &on.name));
        let row = |(at, (entry, caption, icon)): (usize, (Entry, SharedString, &'static str))| {
            let item = Item::new(caption)
                .icon(icon)
                .when(at == 0, |item| item.group(t(cx, key::PAGE_MENU_GAME)))
                .when_some(engine_name.clone().filter(|_| engine == Some(at)), Item::group);
            match entry {
                Entry::Source => self.source(item, game, view, cx),
                Entry::Version => self.version(item, game, view, cx),
                Entry::Process => self.process(item, game, view, cx),
                Entry::Overlay => self.overlay(item, game, profile.overlay(), view, cx),
                Entry::Hotkeys => self.keys(item, game, profile.hotkeys, view, cx),
                entry => picks(item, game, view, move |hero, id, window, cx| hero.pick(id, &entry, window, cx)),
            }
        };
        source.rows(profile.hidden, cx).enumerate().map(row).collect()
    }

    /// `entry`, while the menu still has it: a run may have started since its row was drawn.
    fn pick(&self, id: &GameId, entry: &Entry, window: &mut Window, cx: &mut Context<Self>) {
        let library = self.library.read(cx);
        let Some(game) = library.opened() else { return };
        if !source_options(library, game, self.runs.read(cx).holds(id)).has(entry) {
            return;
        }
        match entry {
            Entry::Hide => toggle_hidden(&self.library, &self.trainers, id, window, cx),
            entry => pick_entry(&self.library, &self.picker, id.clone(), entry.clone(), window, cx),
        }
    }

    /// Where the game runs from, beside `item`.
    fn source(&self, item: Item, game: &Game, view: &WeakEntity<Self>, cx: &App) -> Item {
        let run = |pick: SourcePick| while_open(game, view, move |hero, id, _, cx| pick_source(&hero.library, id, pick.clone(), cx));
        let (rows, used) = source_items(self.library.read(cx), game, run, cx);
        item.branch(rows).when_some(used, Item::meta)
    }

    /// The trainer's releases beside `item`.
    fn version(&self, item: Item, game: &Game, view: &WeakEntity<Self>, cx: &App) -> Item {
        let trainers = self.trainers.read(cx);
        let shown = trainers.sheet(&game.id).and_then(|sheet| sheet.version.as_deref());
        let (rows, current, caption) = version_rows(trainers.releases(game), shown, cx);
        let rows = rows.into_iter().enumerate().map(|(at, (day, mods))| {
            let row = Item::new(day).current(current == Some(at));
            // With no count it is a note, not a release: they load, or there are none.
            let (Some(mods), Some(offer)) = (mods, game.offer()) else { return row.disabled(true) };
            let trainer = offer.id.clone();
            picks(row.meta(mods), game, view, move |hero, id, _, cx| {
                hero.trainers.update(cx, |trainers, cx| trainers.choose_release(id, &trainer, at, cx));
            })
        });
        item.branch(rows).when_some(caption, Item::meta)
    }

    fn process(&self, item: Item, game: &Game, view: &WeakEntity<Self>, cx: &App) -> Item {
        let choose = |row: Item, name: Option<SharedString>| {
            picks(row, game, view, move |hero, id, _, cx| {
                hero.library.update(cx, |library, cx| library.set_process(id, name.as_deref(), cx));
            })
        };
        let own = game.process.as_deref().map_or_else(|| t(cx, key::RUN_PROCESS_AUTO), |name| name.to_owned().into());
        item.branch(process_items(self.runs.read(cx), game.process.as_deref(), choose, cx)).meta(own)
    }

    fn overlay(&self, item: Item, game: &Game, own: Option<OverlayMode>, view: &WeakEntity<Self>, cx: &App) -> Item {
        let mode = InGame::preferred(own, self.settings.read(cx));
        let caption = modes().find(|(_, choice)| *choice == mode).map(|(caption, _)| summary(caption, own.is_none(), cx));
        let choose = |row: Item, mode| {
            picks(row, game, view, move |hero, id, _, cx| hero.trainers.update(cx, |trainers, cx| trainers.set_overlay(id, mode, cx)))
        };
        let rows = iter::once((key::PAGE_AS_SETTINGS, None)).chain(modes().map(|(caption, mode)| (caption, Some(mode))));
        choices(item, rows, own, choose, cx).when_some(caption, Item::meta)
    }

    fn keys(&self, item: Item, game: &Game, own: Option<bool>, view: &WeakEntity<Self>, cx: &App) -> Item {
        let on = self.hotkeys.read(cx).enabled_for(&game.id, cx);
        let choose = |row: Item, on| {
            picks(row, game, view, move |hero, id, _, cx| hero.trainers.update(cx, |trainers, cx| trainers.set_hotkeys(id, on, cx)))
        };
        choices(item, HOTKEYS, own, choose, cx).meta(summary(if on { key::ON } else { key::OFF }, own.is_none(), cx))
    }
}

/// `item`, whose pick is `act` (`while_open`).
fn picks(
    item: Item,
    game: &Game,
    view: &WeakEntity<Hero>,
    act: impl Fn(&mut Hero, &GameId, &mut Window, &mut Context<Hero>) + 'static,
) -> Item {
    item.on_pick(while_open(game, view, act))
}

/// `act` while `game`, whose menu it is in, is still the one open.
fn while_open(
    game: &Game,
    view: &WeakEntity<Hero>,
    act: impl Fn(&mut Hero, &GameId, &mut Window, &mut Context<Hero>) + 'static,
) -> impl Fn(&mut Window, &mut App) + 'static {
    let (id, view) = (game.id.clone(), view.clone());
    move |window, cx| {
        view.update(cx, |hero, cx| {
            if hero.library.read(cx).open_id() == Some(&id) {
                act(hero, &id, window, cx);
            }
        })
        .ok();
    }
}

/// What a setting of the game's own comes to: `inherited` from the app's.
fn summary(caption: Key, inherited: bool, cx: &App) -> SharedString {
    let value = t(cx, caption);
    if inherited { tf(cx, key::PAGE_INHERITED, &[("value", Arg::Str(&value))]) } else { value }
}

/// The `⋯` menu's least width.
const MENU: f32 = 300.;
/// The bar's room above and below its controls, in units: the pinned strip's height counts it.
const BAR_PAD: f32 = 4.;

/// The game's own hotkeys switch: the app's, on, off.
const HOTKEYS: [(Key, Option<bool>); 3] = [(key::PAGE_AS_SETTINGS, None), (key::ON, Some(true)), (key::OFF, Some(false))];

impl Render for Hero {
    fn render(&mut self, _: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let Some(game) = self.library.read(cx).opened().cloned() else { return div().id("hero") };
        let tk = tokens(cx);
        let actions = self.actions(&game, cx).flex_none().ml_auto();
        let scroll = self.scroll.clone();
        h_flex()
            .id("hero")
            .px(tk.u(6.))
            .py(tk.u(BAR_PAD))
            .items_center()
            .gap(tk.u(4.))
            .overflow_x_scroll()
            .track_scroll(&self.scroll)
            // Wider than the pane, the wheel moves the bar alone: its own scroll runs before this stops the page's.
            .on_scroll(move |_, _, cx| {
                if scroll.max_offset().x > px(0.) {
                    cx.stop_propagation();
                }
            })
            .children(self.tabs(&game, cx))
            .child(actions)
    }
}

impl Hero {
    /// Each engine keeps its live dot when another tab is selected.
    fn tabs(&self, game: &Game, cx: &Context<Self>) -> Option<impl IntoElement + use<>> {
        let tk = tokens(cx);
        let (on, current) = self.library.read(cx).engines(cx).choices(game)?;
        let runs = self.runs.read(cx);
        let (library, id, ids) = (self.library.clone(), game.id.clone(), on.iter().map(|engine| engine.id.clone()).collect::<Vec<_>>());
        let pick = move |at: usize, _: &mut Window, cx: &mut App| {
            if let Some(engine) = ids.get(at)
                && library.read(cx).open_id() == Some(&id)
                && library.read(cx).engines(cx).enabled().any(|on| on.id == *engine)
            {
                library.update(cx, |library, cx| library.activate(&id, engine, cx));
            }
        };
        let mut strip = tabs("engines", t(cx, key::PAGE_ENGINES), on.iter().map(|engine| said(cx, &engine.name)), current, pick)
            .boxed()
            .on_media(self.covered(game, cx))
            .flex_none();
        for (at, engine) in on.iter().enumerate() {
            let mods = game.offer_for(&engine.id).map(|offer| offer.cheats);
            let (badge, description) = match mods {
                Some(count) => (count.to_string().into(), tf(cx, key::PAGE_TAB_MODS, &[("count", Arg::Num(count.into()))])),
                None => (t(cx, key::PAGE_TAB_NONE), t(cx, key::PAGE_TAB_NONE)),
            };
            strip = strip.badge(at, description, text(Text::Tag, badge, cx).text_color(tk.color.text_3));
            if runs.live_on(&game.id, &engine.id) {
                strip = strip.live(at);
            }
        }
        Some(strip)
    }
}

fn backdrop(cx: &App) -> bool {
    tweak_ui::look::knobs(cx).stage == tweak_theme::Stage::Artwork
}

/// The title leaves room at the top for the pinned bar.
/// `meta`: the line under the title, instead of the trainer's own.
pub fn banner(game: &Game, trainers: &Trainers, art_shown: bool, meta: Option<AnyElement>, cx: &App) -> Div {
    let tk = tokens(cx);
    let base = tk.stage.base;
    let background = backdrop(cx);
    let cover = || div().absolute().top_0().left_0().size_full();
    div()
        .relative()
        .min_h(px(230.))
        .flex_none()
        .flex()
        .flex_col()
        .justify_between()
        .gap(tk.u(5.))
        .px(tk.u(6.))
        .pt(tk.u(4.))
        .pb(tk.u(5.5))
        .overflow_hidden()
        .when(!background, |hero| hero.border_b_1().border_color(tk.color.stroke_1))
        .when(art_shown && !background, |hero| {
            hero.when_some(super::artwork::header(game), |hero, image| hero.child(cover().child(image)))
                .child(cover().bg(linear_gradient(
                    90.,
                    linear_color_stop(Hsla { a: 0.94, ..base }, 0.),
                    linear_color_stop(Hsla { a: 0.15, ..base }, 0.8),
                )))
                .child(cover().bg(linear_gradient(180., linear_color_stop(Hsla { a: 0., ..base }, 0.4), linear_color_stop(base, 1.))))
        })
        // No art: the stage shows through the accent's glow.
        .when(!art_shown && !background, |hero| {
            hero.child(cover().bg(linear_gradient(
                120.,
                linear_color_stop(Hsla { a: 0., ..base }, 0.35),
                linear_color_stop(tk.color.accent.soft, 1.),
            )))
        })
        .child(div().h(px(tk.character.controls[Size::Lg as usize].height)))
        .child(title(trainers, game, Text::Display, meta, cx).relative())
}

/// The banner has gone from under the hero's bar, by the last layout of the pane `scroll` scrolls (`banner` is its first
/// child).
pub fn alone(scroll: &ScrollHandle, cx: &App) -> bool {
    let tk = tokens(cx);
    let strip = tk.u(BAR_PAD) * 2. + px(tk.character.controls[Size::Lg as usize].height);
    scroll.bounds_for_item(0).is_some_and(|banner| banner.size.height + scroll.offset().y < strip)
}

/// `hero`'s bar over the pane, where the banner leaves it room; once the banner has gone from under it (`alone`), a strip
/// of its own that the pane scrolls beneath.
pub fn pinned(hero: &Entity<Hero>, alone: bool, cx: &App) -> Div {
    let face = if alone { bar(Edge::Bottom, cx).block_mouse_except_scroll() } else { div() };
    face.absolute().top_0().left_0().right_0().child(hero.clone())
}

fn action_icon(id: &'static str, name: SharedString, glyph: Icon, size: f32, color: Hsla, covered: bool, cx: &App) -> Stateful<Div> {
    let tk = tokens(cx);
    let side = tk.character.controls[Size::Lg as usize].height;
    pressable_on_media(covered, id, name, Variant::Outline, Role::Neutral, Size::Lg, cx).w(px(side)).px_0().child(icon(
        glyph.path(),
        size,
        color,
    ))
}
