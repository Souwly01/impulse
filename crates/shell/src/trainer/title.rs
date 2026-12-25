//! A game's name over its mods, version, store and play time.

use client::library::{Game, Support};
use gpui_kit::{AnyElement, App, Div, IntoElement, SharedString, component::h_flex, div, prelude::*, relative};
use i18n::Arg;
use tweak_ui::{
    Role, Text, tokens,
    widgets::{badge, icon, text},
};

use super::Trainers;
use crate::ui::{
    assets::Icon,
    key,
    text::{played, t, tf},
};

/// `role`: the name's text role (`Display`, `Headline`). `meta`: drawn under the name instead of its own.
pub fn title(trainers: &Trainers, game: &Game, role: Text, meta: Option<AnyElement>, cx: &App) -> Div {
    let tk = tokens(cx);
    let has_trainer = game.support != Support::NoTrainer;
    let title_size = tk.text(tk.character.of_text(role).size);
    div()
        .flex()
        .flex_col()
        .gap(title_size * 0.18)
        .child(text(role, SharedString::from(&game.name), cx).line_height(relative(0.95)).text_color(if has_trainer {
            tk.color.text_1
        } else {
            tk.color.text_3
        }))
        .child(meta.unwrap_or_else(|| self::meta(trainers, game, cx).into_any_element()))
}

fn meta(trainers: &Trainers, game: &Game, cx: &App) -> impl IntoElement {
    let tk = tokens(cx);
    let slash = || text(Text::Meta, "/", cx).text_color(tk.color.text_4);
    let mods = match game.support {
        Support::NoTrainer => t(cx, key::TRAINER_NONE),
        // The catalog count, until the trainer itself is there.
        _ => {
            let count = trainers.sheet(&game.id).map_or(game.mods as usize, |sheet| sheet.cheats().len());
            tf(cx, key::TRAINER_MODS, &[("count", Arg::Num(count as f64))])
        }
    };
    let version = match game.matched().and_then(|matched| matched.build) {
        Some(version) => tf(cx, key::TRAINER_VERSION, &[("version", Arg::Num(version.into()))]),
        None if game.installed() => t(cx, key::TRAINER_VERSION_UNKNOWN),
        None => t(cx, key::TRAINER_NOT_INSTALLED),
    };
    let store = game.store.as_ref().map_or_else(|| t(cx, key::PAGE_CUSTOM), SharedString::from);
    let store = game.edition_name().map_or(store.clone(), |edition| format!("{store} {edition}").into());
    let profile = trainers.game_profile(&game.id);
    h_flex()
        .flex_wrap()
        .gap_x(tk.u(2.5))
        .gap_y(tk.u(1.))
        .text_color(tk.color.text_3)
        .child(text(Text::Meta, mods, cx))
        .child(slash())
        .child(
            h_flex()
                .gap(tk.u(1.5))
                .child(text(Text::Meta, version, cx))
                .when(game.support == Support::Ready, |version| version.child(icon(Icon::Check.path(), 13., tk.color.accent.ink)))
                .when(game.update_pending(), |version| {
                    version.child(text(Text::Meta, t(cx, key::TRAINER_UPDATE_PENDING), cx).text_color(tk.color.warning.ink))
                }),
        )
        .child(slash())
        .child(text(Text::Meta, store, cx))
        .when_some(game.trainer_from(), |meta, from| {
            let from = tf(cx, key::TRAINER_FROM, &[("store", Arg::Str(&from.name))]);
            meta.child(slash()).child(match game.misses_own_trainer() {
                true => badge(from, Role::Warning).small().outline(Some(Icon::Warn.path())).into_any_element(),
                false => text(Text::Meta, from, cx).into_any_element(),
            })
        })
        .when(profile.sessions > 0, |meta| {
            let sessions = tf(cx, key::TRAINER_SESSIONS, &[("count", Arg::Num(profile.sessions as f64))]);
            meta.child(slash()).child(text(Text::Meta, played(profile.played, cx), cx)).child(slash()).child(text(Text::Meta, sessions, cx))
        })
}
