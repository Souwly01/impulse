//! What the page shows of a run: its button and stage, the session panel and the note over the cheat list.

use std::time::Duration;

use client::{
    library::{Game, GameId},
    run::Stage,
};
use gpui_kit::{
    AnyElement, App, Div, Entity, IntoElement, SharedString,
    component::{h_flex, v_flex},
    div,
    prelude::*,
    px, relative,
};
use i18n::Arg;
use model::FailureKind;
use tweak_ui::{
    Role, Text, tokens,
    widgets::{Callout, Press, Size, Variant, callout, capped, icon, panel, pressable, pressable_on_media, styled, text},
};

use super::{Ask, Blocked, Runs, State, clock::print, process::process_menu};
use crate::{
    trainer::Trainers,
    ui::{
        assets::Icon,
        key,
        text::{self as texts, t, tf, why},
    },
};

fn label(stage: Stage, game: &GameId, runs: &Runs, cx: &App) -> SharedString {
    let key = match stage {
        Stage::Preparing => key::RUN_PREPARING,
        Stage::WaitingForApp => return tf(cx, key::RUN_RIVAL_WAIT, &[("app", Arg::Str(&rival_name(game, runs, cx)))]),
        Stage::Launching => key::RUN_LAUNCHING,
        Stage::WaitingForGame => match runs.library.read(cx).game(game).and_then(|game| game.process.as_deref()) {
            Some(exe) => return tf(cx, key::RUN_WAITING_FOR, &[("exe", Arg::Str(exe))]),
            None => key::RUN_WAITING,
        },
        Stage::Attaching => key::RUN_ATTACHING,
    };
    t(cx, key)
}

/// What a run of `game` is busy with while it starts or stops, when its cheats wait.
pub fn busy(runs: &Runs, game: &GameId, cx: &App) -> Option<SharedString> {
    match runs.state(game, cx) {
        State::Starting(stage) => Some(label(stage, game, runs, cx)),
        State::Stopping => Some(t(cx, key::RUN_STOPPING)),
        _ => None,
    }
}

fn rival_name(game: &GameId, runs: &Runs, cx: &App) -> SharedString {
    runs.selected_id(game, cx).and_then(|id| runs.rival(id)).map(|rival| texts::text(cx, &rival.name)).unwrap_or_default()
}

/// LAUNCH + ATTACH (through `Ask`), the run's stage, or STOP; `covered`: it lies over art, so STOP
/// takes the page's color under its outline.
pub fn run_button(runs: &Entity<Runs>, ask: &Entity<Ask>, game: &Game, covered: bool, cx: &App) -> impl IntoElement {
    let tk = tokens(cx);
    let run = runs.read(cx);
    let state = run.state(&game.id, cx);
    let starting = match state {
        State::Starting(stage) => Some(stage),
        _ => None,
    };
    let stopping = matches!(state, State::Stopping);
    let stoppable = run.selected_id(&game.id, cx).filter(|_| !stopping);
    let blocked = run.blocked(game, cx);
    let joining = run.live_game() == Some(&game.id);
    let user = joining || run.user_starts(&game.id, cx);
    let launchable = matches!(blocked, None | Some(Blocked::NotRunning | Blocked::Incompatible | Blocked::MustStartFirst));
    let offer_start = user && !joining && launchable && run.starts(game) && !matches!(run.seen(&game.id), Some(Some(_)));
    let stopping_text = t(cx, key::RUN_STOPPING);
    let stop_text = t(cx, key::RUN_STOP);
    let launch_text = t(cx, if user { key::RUN_ATTACH } else { key::RUN_LAUNCH });
    let enter_text = t(cx, key::RUN_ENTER);
    let close = stoppable.filter(|_| starting == Some(Stage::WaitingForApp));
    let selected = |runs: &Runs, cx: &App| runs.library.read(cx).open_id().and_then(|game| runs.selected_id(game, cx));
    let (rival, stop, starter, owner) = (runs.clone(), runs.clone(), runs.clone(), runs.clone());
    let (ask, support) = (ask.clone(), game.support);
    let to_launch = run.request(&game.id, cx);
    let to_start = to_launch.clone();
    h_flex()
        .gap(tk.u(2.))
        .when_some(starting, |bar, stage| bar.child(text(Text::Label, label(stage, &game.id, run, cx), cx).text_color(tk.color.accent.ink)))
        .when_some(close, |bar, attempt| {
            let caption = tf(cx, key::RUN_RIVAL_CLOSE, &[("app", Arg::Str(&rival_name(&game.id, run, cx)))]);
            bar.child(
                pressable_on_media(covered, "close-rival", caption.clone(), Variant::Outline, Role::Accent, Size::Lg, cx)
                    .on_press(move |_, _, cx| {
                        if selected(rival.read(cx), cx) == Some(attempt) {
                            rival.update(cx, |runs, cx| runs.close_rival(attempt, cx));
                        }
                    })
                    .child(caption),
            )
        })
        .when(stopping, |bar| bar.child(text(Text::Label, stopping_text, cx).text_color(tk.color.accent.ink)))
        .when_some(stoppable, |bar, attempt| {
            let caption = if starting.is_some() { t(cx, key::RUN_ASK_CANCEL) } else { stop_text };
            bar.child(
                pressable_on_media(covered, "stop", caption.clone(), Variant::Outline, Role::Accent, Size::Lg, cx)
                    .on_press(move |_, _, cx| {
                        if selected(stop.read(cx), cx) == Some(attempt) {
                            stop.update(cx, |runs, cx| runs.stop(attempt, cx));
                        }
                    })
                    .child(div().size(px(9.)).flex_none().bg(tk.color.accent.base))
                    .child(caption),
            )
        })
        .children(process_menu(runs, game, covered, cx))
        .when(offer_start, |bar| {
            let caption = t(cx, key::RUN_START_GAME);
            bar.child(
                pressable_on_media(covered, "start-game", caption.clone(), Variant::Outline, Role::Neutral, Size::Lg, cx)
                    .on_press(move |_, _, cx| {
                        starter.update(cx, |runs, cx| {
                            if let Some(seen) = to_start.as_ref().filter(|seen| seen.holds(runs, cx)) {
                                runs.start_game(seen.game.clone(), cx);
                            }
                        })
                    })
                    .child(caption),
            )
        })
        .when(launchable, |bar| {
            let face = pressable("launch", launch_text.clone(), Variant::Solid, Role::Accent, Size::Lg, cx)
                .on_press_unless(blocked.is_some(), move |_, window, cx| {
                    if let Some(seen) = to_launch.as_ref().filter(|seen| seen.holds(owner.read(cx), cx)) {
                        ask.update(cx, |ask, cx| ask.launch(seen.game.clone(), support, window, cx));
                    }
                })
                .when(!user, |face| face.pl(tk.u(4.)).gap(tk.u(3.)).child(icon(Icon::Play.path(), 13., tk.color.accent.fg)))
                .child(launch_text);
            match blocked.is_some() {
                true => bar.child(face),
                false => bar.child(capped(face, "launch-key", enter_text, Variant::Solid, Role::Accent, Size::Lg, cx)),
            }
        })
}

/// The live run's clock, or the last run's time, over the active count and `scope`, the hotkeys' switch.
/// `strip`: all of it in one line that wraps.
pub fn session_panel(runs: &Runs, trainers: &Trainers, game: &Game, strip: bool, scope: AnyElement, cx: &App) -> Div {
    let tk = tokens(cx);
    let running = runs.is_live(&game.id, cx);
    let live = runs.clock().filter(|_| runs.live_game() == Some(&game.id));
    let last = trainers.game_profile(&game.id).last;
    let title = t(cx, if live.is_none() && last > 0 { key::RUN_LAST_SESSION } else { key::RUN_SESSION });
    let sheet = trainers.sheet(&game.id);
    let total = sheet.map_or(game.mods as usize, |sheet| sheet.cheats().len());
    let active = match (running, sheet) {
        (true, Some(sheet)) => format!("{:02}", sheet.active()),
        _ => "-".to_owned(),
    };
    let active = h_flex()
        .gap(tk.u(2.))
        .child(text(Text::Code, active, cx).text_color(if running { tk.color.accent.ink } else { tk.color.text_4 }))
        .child(text(Text::Code, format!("/ {total}"), cx).text_color(tk.color.text_4));
    let clock = |role: Text| {
        let face = styled(div(), role, tk).line_height(relative(1.15)).text_color(if running { tk.color.text_1 } else { tk.color.text_4 });
        match live {
            Some(clock) => face.child(clock.clone()),
            None => face.child(print(Duration::from_secs(last))),
        }
    };
    let box_el = panel(cx).flex().px(tk.u(4.));
    if strip {
        let pair = |name: SharedString| h_flex().gap(tk.u(3.)).child(caption(name, cx));
        return box_el
            .flex_wrap()
            .items_center()
            .gap_x(tk.u(8.))
            .gap_y(tk.u(1.5))
            .py(tk.u(2.5))
            .child(pair(title).child(clock(Text::Headline)))
            .child(div().flex_1())
            .child(pair(t(cx, key::RUN_ACTIVE)).child(active))
            .child(pair(t(cx, key::RUN_HOTKEYS)).child(scope));
    }
    // In a taller box the stats keep to its bottom.
    box_el
        .flex_col()
        .justify_between()
        .pt(tk.u(3.5))
        .pb(tk.u(1.5))
        .child(v_flex().child(caption(title, cx)).child(clock(Text::Figure).mt(tk.u(1.5)).mb(tk.u(2.5))))
        .child(v_flex().child(stat(t(cx, key::RUN_ACTIVE), cx).child(active)).child(stat(t(cx, key::RUN_HOTKEYS), cx).child(scope)))
}

/// The line above the cheat list while the trainer is not live; none while it starts or stops, which the list's first
/// section says (`busy`). A game the user starts: whether it runs, which a press finding none says again.
pub fn run_note(runs: &Runs, game: &GameId, cx: &App) -> Option<Div> {
    let tk = tokens(cx);
    let line = |words: SharedString, color| text(Text::Meta, words, cx).text_color(color);
    let dotted =
        |words, color| h_flex().items_center().gap(tk.u(2.)).child(div().size(px(7.)).flex_none().bg(color)).child(line(words, color));
    if let Some(listed) = runs.library.read(cx).game(game) {
        match runs.blocked(listed, cx) {
            Some(Blocked::Incompatible) => return Some(line(t(cx, key::RUN_INCOMPATIBLE), tk.color.warning.ink)),
            Some(Blocked::MustStartFirst) => return Some(line(t(cx, key::RUN_FIRST_ONLY), tk.color.warning.ink)),
            Some(Blocked::NoLauncher) => return Some(line(t(cx, key::RUN_NEEDS_LAUNCH), tk.color.warning.ink)),
            _ => {}
        }
    }
    match (runs.state(game, cx), runs.seen(game)) {
        (State::Failed(error), _) if runs.ended_by_itself(game, cx).is_some() => Some(dotted(why(cx, error), tk.color.danger.ink)),
        (State::Failed(error), _) if error.kind != FailureKind::ExternalLaunch => Some(line(why(cx, error), tk.color.warning.ink)),
        (_, Some(Some(process))) => {
            let exe = process.path.file_name().unwrap_or_default().to_string_lossy();
            Some(dotted(tf(cx, key::RUN_RUNNING, &[("exe", Arg::Str(&exe))]), tk.color.success.ink))
        }
        (State::Starting(_) | State::Stopping, _) => None,
        (State::Failed(_) | State::Idle, _) if runs.user_starts(game, cx) => {
            // Proton starts no game in a prefix Impulse is open in.
            let first = if runs.apart(game) { key::RUN_QUIT_FIRST } else { key::RUN_START_FIRST };
            Some(line(t(cx, first), tk.color.text_2))
        }
        _ => Some(line(t(cx, key::RUN_IDLE), tk.color.text_3)),
    }
}

/// Over the cheat list, until the next run: a live run that ended by itself, and that its mods may stay on.
pub fn ended_callout(runs: &Runs, game: &GameId, cx: &App) -> Option<Callout> {
    let error = runs.ended_by_itself(game, cx)?;
    let title = tf(cx, key::RUN_ENDED, &[("why", Arg::Str(&why(cx, error)))]);
    Some(callout(Role::Danger, title).description(t(cx, key::RUN_UNSTOPPED)).glyph(Icon::Warn.path()))
}

fn caption(label: SharedString, cx: &App) -> Div {
    text(Text::Eyebrow, label, cx).text_color(tokens(cx).color.text_3)
}

fn stat(name: SharedString, cx: &App) -> Div {
    h_flex().h(px(40.)).justify_between().border_t_1().border_color(tokens(cx).color.stroke_1).child(caption(name, cx))
}
