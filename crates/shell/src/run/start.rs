//! Only the first attempt can launch. Later attempts get the pinned process, never a discovery request.

use blocking::unblock;
use client::{
    library::GameId,
    run::{self, Site, Stage},
};
use gpui_kit::Context;
use model::{Failure, FailureKind, Plan, Rival};

use super::{Failed, Play, RunEvent, RunId, Runs, Slot};
use crate::ui::{
    key,
    text::{app_text, text},
};

impl Runs {
    pub fn start(&mut self, game: GameId, cx: &mut Context<Self>) {
        self.try_start(&game, cx);
    }

    pub(super) fn try_start(&mut self, game: &GameId, cx: &mut Context<Self>) -> bool {
        let library = self.library.read(cx);
        let Some(listed) = library.game(game).filter(|_| library.open_id() == Some(game)) else { return false };
        if self.needs_warning() {
            return false;
        }
        let Ok(copy) = self.admitted(listed, cx) else { return false };
        let Some(offer) = listed.offer() else { return false };
        let Some(site) = listed.target() else { return false };
        let site = Site { under_way: self.hosted.contains(game), ..site };
        let game = game.clone();
        let (sheet, engine, trainer) = (copy.id, offer.engine.clone(), copy.trainer.clone());
        let plan = Plan { launch: self.starter(&game, copy), ..copy.plan.clone() };
        let process = self.process().cloned();
        if self.playing.as_ref().is_some_and(|live| live.session.has_exited()) {
            return false;
        }
        self.resume = None;
        self.starts += 1;
        let id = RunId(self.starts);
        self.failures.retain(|failed| process.is_some() && failed.trainer.as_ref() != Some(&trainer));
        let Some(engines) = self.engines.hold() else {
            let error = Failure::new(FailureKind::Refused).saying(app_text(key::RUN_SWITCHING));
            self.failures.push(Failed { game, trainer: Some(trainer), error, may_remain: false });
            self.changed(RunEvent::Failed, cx);
            return true;
        };
        let held = self.holds.hold(game.clone(), engine.clone(), trainer);
        let hold = self.trainers.update(cx, |trainers, cx| trainers.hold(sheet, cx));
        let rival = plan.rival.clone();
        let task = cx.spawn(async move |runs, cx| {
            let (progress, mut progress_cx) = (runs.clone(), cx.clone());
            let stage = move |stage| {
                progress.update(&mut progress_cx, |runs, cx| runs.staged(id, stage, cx)).ok();
            };
            let outcome = match process {
                Some(process) => run::join(process, site, plan, stage).await.map(|live| (None, live)),
                None => run::start(site, plan, stage).await.map(|(game, live)| (Some(game), live)),
            };
            runs.update(cx, |runs, cx| runs.attached(id, outcome, cx)).ok();
        });
        let play = Play::Busy { stage: Stage::Preparing, rival };
        self.slots.push(Slot { id, game, engine, sheet, play, _task: task, _hold: hold, _engines: engines, held });
        self.changed(RunEvent::Starting, cx);
        true
    }

    fn staged(&mut self, id: RunId, stage: Stage, cx: &mut Context<Self>) {
        if let Some(slot) = self.slot_mut(id)
            && let Play::Busy { stage: current, .. } = &mut slot.play
        {
            *current = stage;
            self.programs.open = None;
            cx.notify();
        }
    }

    pub(super) fn rival(&self, id: RunId) -> Option<&Rival> {
        match &self.slot(id)?.play {
            Play::Busy { stage: Stage::WaitingForApp, rival, .. } => rival.as_ref(),
            _ => None,
        }
    }

    pub(super) fn close_rival(&mut self, id: RunId, cx: &mut Context<Self>) {
        let Some(rival) = self.rival(id).cloned() else { return };
        let name = text(cx, &rival.name).to_string();
        cx.spawn(async move |runs, cx| {
            let Err(mut e) = unblock(move || run::close(&rival)).await else { return };
            if e.kind == FailureKind::Protected {
                e = e.saying(app_text(key::RUN_RIVAL_ELEVATED).arg("app", name));
            }
            runs.update(cx, |runs, cx| {
                if runs.rival(id).is_some() {
                    runs.failed(id, e, cx);
                }
            })
            .ok();
        })
        .detach();
    }
}
