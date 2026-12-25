//! The same admission check backs the controls and the synchronous reservation.

use client::{
    library::{Game, GameId},
    run::Denied,
    trainer::Sheet,
};
use gpui_kit::App;
use i18n::Key;
use model::Launch;

use super::Runs;
use crate::ui::key;

#[derive(Clone, Copy, PartialEq, Debug)]
pub enum Blocked {
    Busy,
    NotInstalled,
    /// Under Wine: what would start the game is out of reach.
    NoLauncher,
    NoTrainer,
    NotRunning,
    Incompatible,
    MustStartFirst,
}

impl Blocked {
    /// `quit_first`: `Runs::quit_first` of the game.
    pub fn text(self, quit_first: bool) -> Key {
        match self {
            Self::Busy => key::REMOTE_START_BUSY,
            Self::NotInstalled => key::REMOTE_START_NOT_INSTALLED,
            Self::NoLauncher => key::RUN_NEEDS_LAUNCH,
            Self::NoTrainer => key::REMOTE_START_NO_TRAINER,
            Self::NotRunning if quit_first => key::RUN_QUIT_FIRST,
            Self::NotRunning => key::REMOTE_START_NOT_RUNNING,
            Self::Incompatible => key::RUN_INCOMPATIBLE,
            Self::MustStartFirst => key::RUN_FIRST_ONLY,
        }
    }
}

impl Runs {
    pub fn blocked(&self, game: &Game, cx: &App) -> Option<Blocked> {
        self.admitted(game, cx).err()
    }

    pub(super) fn admitted<'a>(&self, game: &Game, cx: &'a App) -> Result<&'a Sheet, Blocked> {
        if !game.installed() {
            return Err(Blocked::NotInstalled);
        }
        if self.is_active() {
            let live = self.playing.as_ref().ok_or(Blocked::Busy)?;
            if live.id != game.id || !game.install_in_use().is_some_and(|install| live.session.same_install(install)) {
                return Err(Blocked::Busy);
            }
        }
        let offer = game.offer().ok_or(Blocked::NoTrainer)?;
        let sheet = self.trainers.read(cx).current(game).ok_or(Blocked::NoTrainer)?;
        // The game Impulse was started for too: it runs before its trainer is there.
        if sheet.plan.launch == Launch::Required && client::wine() {
            return Err(Blocked::NoLauncher);
        }
        let occupied = self.slots.iter().map(|slot| &slot.engine);
        self.engines.admit(&offer.engine, sheet.plan.launch, occupied).map_err(|reason| match reason {
            Denied::Occupied => Blocked::Busy,
            Denied::Incompatible => Blocked::Incompatible,
            Denied::MustStartFirst => Blocked::MustStartFirst,
        })?;
        if self.seen(&game.id) == Some(None) {
            return Err(Blocked::NotRunning);
        }
        Ok(sheet)
    }

    /// The game list can queue a first start before its sheet loads, never a join.
    pub fn launchable(&self, game: &Game) -> bool {
        self.queued(game) && !self.apart(&game.id)
    }

    /// Whether `game` may be waited for: its trainer's load, then the game itself where the user starts it.
    pub(super) fn queued(&self, game: &Game) -> bool {
        !self.is_active() && game.installed()
    }

    /// Under Wine no launcher is in reach: a game Impulse was not started for is the user's to start.
    pub(super) fn apart(&self, game: &GameId) -> bool {
        client::wine() && !self.hosted.contains(game)
    }

    /// Proton starts no game in a prefix Impulse is open in. Not told while the game Impulse was started for is unknown.
    pub fn quit_first(&self, game: &GameId) -> bool {
        self.apart(game) && self.resume.is_none()
    }

    /// Whether Impulse may start `game` alone: the one it was started for is under way.
    pub fn starts(&self, game: &Game) -> bool {
        self.launchable(game) && !self.hosted.contains(&game.id)
    }

    /// Who starts the game of `sheet`.
    pub(super) fn starter(&self, game: &GameId, sheet: &Sheet) -> Launch {
        starter(sheet.plan.launch, self.apart(game))
    }
}

fn starter(own: Launch, apart: bool) -> Launch {
    if apart && own == Launch::Start { Launch::User } else { own }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_game_out_of_reach_is_the_users_to_start_unless_its_trainer_must() {
        assert_eq!(
            [Launch::Start, Launch::User, Launch::Required].map(|own| starter(own, true)),
            [Launch::User, Launch::User, Launch::Required]
        );
        assert_eq!(starter(Launch::Start, false), Launch::Start);
    }
}
