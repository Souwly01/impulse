//! The game list with what it takes from the slices it cannot name: its rows' marks and their right-click menu.

use std::rc::Rc;

use client::library::{GameId, Support};
use gpui_kit::{App, Entity, SharedString, Window, prelude::*};
use i18n::{Arg, Key};
use tweak_ui::widgets::{Item, toast};

use super::owners::Owners;
use crate::{
    help::Help,
    library::{Actions, Commands, Favorite, Library, Marks, Played, Sidebar, hide_face},
    run::{Ask, RunEvent, Runs},
    search,
    trainer::{GameMarksChanged, Trainers},
    ui::{
        Run,
        assets::Icon,
        key, say,
        text::{english, t, tf},
    },
};

pub(super) fn sidebar(owners: &Owners, help: &Entity<Help>, actions: Actions, window: &mut Window, cx: &mut App) -> Entity<Sidebar> {
    let Owners { settings, library, trainers, runs, picker, .. } = owners;
    cx.new(|cx| {
        // What `marks` reads: a cheat's value or key leaves the list alone.
        cx.subscribe(trainers, |sidebar: &mut Sidebar, _, _: &GameMarksChanged, cx| sidebar.remark(cx)).detach();
        cx.subscribe(runs, |sidebar: &mut Sidebar, _, event: &RunEvent, cx| {
            if event.changes_state() {
                sidebar.remark(cx);
            }
        })
        .detach();
        cx.observe(help, |sidebar: &mut Sidebar, help, cx| sidebar.set_touring(help.read(cx).touring(cx), cx)).detach();
        let marks = marks(trainers.clone(), runs.clone());
        Sidebar::new(library.clone(), settings.clone(), picker.clone(), marks, actions, window, cx)
    })
}

/// The starred games, those Impulse ran, and the run.
fn marks(trainers: Entity<Trainers>, runs: Entity<Runs>) -> impl Fn(&App) -> Marks {
    move |cx| {
        let trainers = trainers.read(cx);
        let favorites = trainers.profiles().favorites().map(|(id, record)| (id.clone(), record)).collect();
        let hidden = trainers.profiles().hidden().cloned().collect();
        let runs = runs.read(cx);
        let waiting = runs.waiting().cloned();
        Marks { favorites, hidden, played: played(trainers), live: runs.live_game().cloned(), waiting }
    }
}

/// Each game Impulse ran but the hidden ones, for the search's Recent.
pub(super) fn history(trainers: Entity<Trainers>) -> impl Fn(&App) -> Played {
    move |cx| {
        let trainers = trainers.read(cx);
        let mut played = played(trainers);
        played.retain(|id, _| !trainers.game_profile(id).hidden);
        played
    }
}

fn played(trainers: &Trainers) -> Played {
    trainers.profiles().played().map(|(id, played)| (id.clone(), played)).collect()
}

/// Takes the game off the list, with an Undo as its row goes, or puts it back.
pub(super) fn toggle_hidden(library: &Entity<Library>, trainers: &Entity<Trainers>, id: &GameId, window: &mut Window, cx: &mut App) {
    let hide = !trainers.read(cx).game_profile(id).hidden;
    trainers.update(cx, |trainers, cx| trainers.set_hidden(id, hide, cx));
    let Some(name) = library.read(cx).game(id).filter(|_| hide).map(|game| game.name.clone()) else { return };
    let (trainers, id) = (trainers.clone(), id.clone());
    let note = toast(tf(cx, key::PAGE_HIDDEN, &[("name", Arg::Str(&name))])).action(t(cx, key::PAGE_UNDO), move |_, cx| {
        trainers.update(cx, |trainers, cx| trainers.set_hidden(&id, false, cx));
    });
    say(note, window, cx);
}

/// A command on a game, as its right-click menu and the search offer it; `key` names it.
struct GameCommand {
    key: Key,
    icon: &'static str,
    enabled: bool,
    /// Starts a group.
    apart: bool,
    run: Run,
}

/// The game commands' two faces: a row's right-click menu with its star, and the open game's enabled ones in the
/// search, tagged with its name. The search keeps its rows while open: a pick runs the command as it is then, only
/// while the game is still open and the command still offered (a Star picked after a phone starred it does nothing).
pub(super) fn actions(library: Entity<Library>, trainers: Entity<Trainers>, runs: Entity<Runs>, ask: Entity<Ask>) -> (Actions, Commands) {
    let star: Favorite = {
        let trainers = trainers.clone();
        Rc::new(move |id: &GameId, cx: &mut App| trainers.update(cx, |trainers, cx| trainers.toggle_favorite(id, cx)))
    };
    let commands: Rc<GameCommands> = Rc::new(Box::new(commands(library.clone(), trainers, runs, ask, star.clone())));
    let menu = {
        let commands = commands.clone();
        Box::new(move |id: &GameId, cx: &App| {
            let item = |command: GameCommand| {
                let item = Item::new(t(cx, command.key)).icon(command.icon).disabled(!command.enabled);
                let item = item.on_pick(move |window, cx| (command.run)(window, cx));
                if command.apart { item.rule() } else { item }
            };
            commands(id, cx).into_iter().map(item).collect()
        })
    };
    let search: Commands = Box::new(move |cx| {
        let Some(game) = library.read(cx).opened() else { return Vec::new() };
        let tag = SharedString::from(&game.name);
        let command = |command: GameCommand| {
            let (library, commands, id, key) = (library.clone(), commands.clone(), game.id.clone(), command.key);
            let run: Run = Rc::new(move |window, cx| {
                // A reload keeps the open id while no game is open.
                let still = library.read(cx).opened().is_some_and(|game| game.id == id);
                let live = still.then(|| commands(&id, cx).into_iter().find(|now| now.key == key && now.enabled)).flatten();
                if let Some(live) = live {
                    (live.run)(window, cx);
                }
            });
            search::Item::command(t(cx, command.key), english(cx, command.key), tag.clone(), command.icon, run)
        };
        commands(&game.id, cx).into_iter().filter(|command| command.enabled).map(command).collect()
    });
    (Actions { menu, favorite: star }, search)
}

type GameCommands = Box<dyn Fn(&GameId, &App) -> Vec<GameCommand>>;

/// LAUNCH + ATTACH (the game opens: only the open game's trainer loads), the game alone, the star, its folder, hiding
/// it. A starred game not installed has the star only.
fn commands(
    library: Entity<Library>,
    trainers: Entity<Trainers>,
    runs: Entity<Runs>,
    ask: Entity<Ask>,
    star: Favorite,
) -> impl Fn(&GameId, &App) -> Vec<GameCommand> {
    move |id, cx| {
        let command = |key, icon, enabled, run| GameCommand { key, icon, enabled, apart: false, run };
        let toggle: Run = {
            let (star, id) = (star.clone(), id.clone());
            Rc::new(move |_, cx| star(&id, cx))
        };
        let star = match trainers.read(cx).game_profile(id).favorite {
            true => command(key::PAGE_UNSTAR, Icon::StarOff.path(), true, toggle),
            false => command(key::PAGE_STAR, Icon::Star.path(), true, toggle),
        };
        let star = GameCommand { apart: true, ..star };
        let Some(game) = library.read(cx).game(id) else { return vec![star] };
        let barred = runs.read(cx).barred(game).is_some();
        // The trainer the game would load: an engine's tab chosen with none has nothing to attach.
        let trained = game.offer().is_some() && game.support != Support::NoTrainer;
        let (support, folder) = (game.support, game.location().map(Rc::<std::path::Path>::from));
        let launch: Run = {
            let (ask, id, library, runs) = (ask.clone(), id.clone(), library.clone(), runs.clone());
            let stamp = game.stamp.clone();
            Rc::new(move |window, cx| {
                let Some(game) = library.read(cx).game(&id) else { return };
                if game.stamp == stamp && runs.read(cx).barred(game).is_none() {
                    ask.update(cx, |ask, cx| ask.launch(id.clone(), support, window, cx));
                }
            })
        };
        let start: Run = {
            let (runs, id) = (runs.clone(), id.clone());
            Rc::new(move |_, cx| runs.update(cx, |runs, cx| runs.start_alone(id.clone(), cx)))
        };
        let found = folder.is_some();
        let reveal: Run = Rc::new(move |_, cx| {
            if let Some(folder) = &folder {
                cx.open_with_system(folder);
            }
        });
        let hide: Run = {
            let (library, trainers, id) = (library.clone(), trainers.clone(), id.clone());
            Rc::new(move |window, cx| toggle_hidden(&library, &trainers, &id, window, cx))
        };
        let (caption, icon) = hide_face(trainers.read(cx).game_profile(id).hidden);
        vec![
            command(key::RUN_LAUNCH, Icon::Play.path(), !barred && trained, launch),
            command(key::LIBRARY_START_ALONE, Icon::PlayOutline.path(), runs.read(cx).starts(game), start),
            star,
            command(key::PAGE_FOLDER, Icon::Folder.path(), found, reveal),
            command(caption, icon, true, hide),
        ]
    }
}
