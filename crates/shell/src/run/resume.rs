//! A restart as administrator, a game Impulse hosts, or a launch from the game list continues a launch: once the game
//! is listed it is opened, and started once its trainer is there. The "game updated" question is not asked again: the
//! user answered it before.

use blocking::unblock;
use client::library::GameId;
use gpui_kit::{Context, Entity, Subscription};

use super::{Pending, Runs};
use crate::{
    library::{Library, LibraryEvent},
    trainer::{TrainerEvent, Trainers},
};

pub(super) struct Resume {
    game: Pending,
    opened: Option<(GameId, Option<model::Ref>)>,
    _watch: [Subscription; 2],
}

impl Resume {
    pub fn new(game: Pending, library: &Entity<Library>, trainers: &Entity<Trainers>, cx: &mut Context<Runs>) -> Self {
        let listed = cx.subscribe(library, |runs, _, event: &LibraryEvent, cx| match event {
            LibraryEvent::Listed => runs.resume_open(cx),
            LibraryEvent::Opened | LibraryEvent::Switched => runs.resume_start(cx),
            _ => {}
        });
        let installed = cx.subscribe(trainers, |runs, _, event: &TrainerEvent, cx| {
            // `Changed` too: a sheet the run before held is free again.
            if matches!(event, TrainerEvent::Installed(_) | TrainerEvent::Changed(_)) {
                runs.resume_start(cx);
            }
        });
        Self { game, opened: None, _watch: [listed, installed] }
    }
}

impl Runs {
    /// Continues a launch: `game` opens once listed and starts once it can.
    pub fn resume(&mut self, game: Pending, cx: &mut Context<Self>) {
        if let Pending::Exe(exe) = &game {
            self.refresh_hosted(exe, cx);
            // The hosted game outlives the one-shot auto-start, even across a catalog refresh.
            let exe = exe.clone();
            cx.subscribe(&self.library, move |runs, _, _: &crate::library::OwnersChanged, cx| {
                runs.refresh_hosted(&exe, cx);
                runs.resume_open(cx);
            })
            .detach();
        }
        self.resume = Some(Resume::new(game, &self.library, &self.trainers, cx));
        self.resume_open(cx);
    }

    /// LAUNCH: starts `game` when it is open and can start, else opens it and starts it once it can; nothing for a game
    /// not listed or not `queued`.
    pub fn launch(&mut self, game: GameId, cx: &mut Context<Self>) {
        if !self.try_start(&game, cx) && self.library.read(cx).game(&game).is_some_and(|game| self.queued(game).is_ok()) {
            self.resume(Pending::Game(game), cx);
        }
    }

    /// RESTART AS ADMINISTRATOR: the new Impulse launches `game`; this one quits once the prompt is accepted.
    pub fn restart_elevated(&mut self, game: GameId, cx: &mut Context<Self>) {
        if self.is_active() {
            return;
        }
        self.handing_over = true;
        cx.notify();
        let restart = self.restart;
        cx.spawn(async move |runs, cx| {
            let restarted = unblock(move || restart(&game)).await;
            runs.update(cx, |runs, cx| match restarted {
                // The new Impulse waits for this one to end before it takes over.
                Ok(true) => cx.quit(),
                declined => {
                    if let Err(e) = declined {
                        log::warn!("restart as administrator: {e:#}");
                    }
                    runs.handing_over = false;
                    cx.notify();
                }
            })
            .ok();
        })
        .detach();
    }

    fn refresh_hosted(&mut self, exe: &std::path::Path, cx: &mut Context<Self>) {
        let Some(games) = self.library.read(cx).hosted(exe) else { return };
        if games != self.hosted {
            self.hosted = games;
            self.follow_seen(cx);
            cx.notify();
        }
    }

    /// The game is listed: open it, since startup may have restored another and only the open game's trainer loads.
    pub(super) fn resume_open(&mut self, cx: &mut Context<Self>) {
        let Some(resume) = self.resume.as_mut().filter(|resume| resume.opened.is_none()) else { return };
        let library = self.library.read(cx);
        let game = match &resume.game {
            Pending::Game(game) => library.game(game).map(|listed| listed.id.clone()),
            Pending::Exe(_) => match self.hosted.as_slice() {
                [] => return,
                [game] => Some(game.clone()),
                _ => {
                    self.resume = None;
                    return;
                }
            },
        };
        let Some(game) = game else { return };
        if let Pending::Exe(exe) = &resume.game
            && !self.library.update(cx, |library, cx| library.started_by(&game, exe, cx))
        {
            // Started, it would run the user's executable beside this one.
            self.resume = None;
            return self.library.update(cx, |library, cx| library.open(game, cx));
        }
        let library = self.library.read(cx);
        let open = library.open_id() == Some(&game);
        let trainer = library.game(&game).and_then(|listed| listed.stamp.trainer.clone());
        resume.opened = Some((game.clone(), trainer));
        match open {
            // Opened again, the page would drop what it shows of the game: the cheats' filter, a map.
            true => self.resume_start(cx),
            // `Opened` starts it, once the process watch follows the game.
            false => self.library.update(cx, |library, cx| library.open(game, cx)),
        }
    }

    /// Starts the game once, when it can. The user opening another game drops the request.
    pub(super) fn resume_start(&mut self, cx: &mut Context<Self>) {
        let Some(Resume { game: request, opened: Some((game, trainer)), .. }) = &self.resume else { return };
        let library = self.library.read(cx);
        let changed = matches!(request, Pending::Exe(_)) && self.hosted.as_slice() != std::slice::from_ref(game);
        let listed = library.game(game);
        let replaced = trainer.as_ref().is_some_and(|id| listed.and_then(|game| game.stamp.trainer.as_ref()) != Some(id));
        if changed || replaced || library.open_id() != Some(game) || self.is_active() {
            self.resume = None;
        } else {
            self.start(game.clone(), cx);
        }
    }
}
