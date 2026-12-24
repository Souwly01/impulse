//! A game the user starts, for a trainer that attaches only then: whether its program runs (Attach waits for it,
//! followed while no run is active) and Start game.

use blocking::unblock;
use client::{library::GameId, run};
use futures::StreamExt;
use gpui_kit::{App, Context, Task};
use model::{Launch, Process, Rule};

use super::{Failed, RunEvent, Runs};

pub(super) struct Seen {
    game: GameId,
    /// What the watch follows: the trainer's target in the install in use.
    rule: Rule,
    /// `Some(None)` while it does not run; `None` once the watch could not start or stopped: Attach then finds out on
    /// press, as before, and the watch is not tried again for this rule.
    state: Option<Option<Process>>,
    _watch: Task<()>,
}

impl Runs {
    /// `game`'s program while a trainer the user starts waits for it: `Some(None)` while it does not run.
    pub fn seen(&self, game: &GameId) -> Option<Option<&Process>> {
        let seen = self.seen.as_ref().filter(|seen| seen.game == *game)?;
        seen.state.as_ref().map(Option::as_ref)
    }

    /// `game`'s trainer attaches only to a game the user started: Attach, with Start game beside it where it can be.
    pub fn user_starts(&self, game: &GameId, cx: &App) -> bool {
        self.trainers.read(cx).sheet(game).is_some_and(|sheet| self.starter(game, sheet) == Launch::User)
    }

    /// Follows the open game while its trainer attaches only to a game the user started and no run is active.
    pub(super) fn follow_seen(&mut self, cx: &mut Context<Self>) {
        let (library, trainers) = (self.library.read(cx), self.trainers.read(cx));
        let wanted = library.opened().filter(|_| !self.is_active()).and_then(|game| {
            let sheet = trainers.sheet(&game.id).filter(|sheet| self.starter(&game.id, sheet) == Launch::User)?;
            Some((game.id.clone(), run::rule(&sheet.plan.target, &game.target()?)))
        });
        if self.seen.as_ref().map(|seen| (&seen.game, &seen.rule)) == wanted.as_ref().map(|(game, rule)| (game, rule)) {
            return;
        }
        self.seen = wanted.map(|(game, rule)| {
            let (state, watch) = match run::seen(rule.clone()) {
                Ok(mut changes) => (
                    Some(None),
                    cx.spawn(async move |runs, cx| {
                        while let Some(process) = changes.next().await {
                            runs.update(cx, |runs, cx| runs.saw(Some(process), cx)).ok();
                        }
                        // The watch's thread logged why it stopped.
                        runs.update(cx, |runs, cx| runs.saw(None, cx)).ok();
                    }),
                ),
                Err(e) => {
                    log::warn!("cannot watch for {game}'s program: {e}");
                    (None, Task::ready(()))
                }
            };
            Seen { game, rule, state, _watch: watch }
        });
        cx.emit(RunEvent::Seen);
        cx.notify();
    }

    fn saw(&mut self, state: Option<Option<Process>>, cx: &mut Context<Self>) {
        let Some(seen) = self.seen.as_mut().filter(|seen| seen.state != state) else { return };
        seen.state = state;
        cx.emit(RunEvent::Seen);
        cx.notify();
        // A run resumed after a restart as administrator waits for the game to be seen too.
        self.resume_start(cx);
    }

    /// Start game from the game list: the game alone, so a launch waiting for it is dropped.
    pub fn start_alone(&mut self, game: GameId, cx: &mut Context<Self>) {
        if !self.is_active() {
            self.resume = None;
            self.start_game(game, cx);
        }
    }

    /// Start game: the game alone through its launcher, as the user would start it. A failure shows as the run's line
    /// unless a run came since; an older one goes as the user tries again.
    pub fn start_game(&mut self, game: GameId, cx: &mut Context<Self>) {
        let Some(listed) = self.library.read(cx).game(&game).filter(|listed| self.starts(listed)) else {
            return;
        };
        let Some(site) = listed.target() else { return };
        let trainer = listed.stamp.trainer.clone();
        self.failures.clear();
        self.starts += 1;
        cx.notify();
        let starts = self.starts;
        cx.spawn(async move |runs, cx| {
            if let Err(e) = unblock(move || run::start_game(&site)).await {
                runs.update(cx, |runs, cx| {
                    if runs.starts == starts && !runs.is_active() {
                        runs.failures.push(Failed { game, trainer, error: e, may_remain: false });
                        runs.changed(RunEvent::Failed, cx);
                    }
                })
                .ok();
            }
        })
        .detach();
    }
}
