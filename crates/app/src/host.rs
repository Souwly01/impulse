//! A launcher's wrapper starts Impulse in a game's place: `--game <exe> [arguments]`. Impulse starts the game, so
//! the two share a Wine session, and ends with it.

use std::{env, path::PathBuf, process::Command};

use gpui_kit::App;

const GAME: &str = "--game";

pub struct Hosted {
    pub exe: PathBuf,
    command: Command,
}

impl Hosted {
    /// The game named after the flag, in its folder; not started yet.
    pub fn parse() -> Option<Self> {
        let mut args = env::args_os().skip(1);
        args.find(|arg| arg == GAME)?;
        let exe = PathBuf::from(args.next()?);
        let mut command = Command::new(&exe);
        command.args(args);
        if let Some(dir) = exe.parent().filter(|dir| !dir.as_os_str().is_empty()) {
            command.current_dir(dir);
        }
        Some(Self { exe, command })
    }

    /// Starts the game alone: another Impulse is up, and this one ends.
    pub fn hand_over(mut self) {
        if let Err(e) = self.command.spawn() {
            log::warn!("the game {} did not start: {e}", self.exe.display());
        }
    }

    /// Starts the game and quits Impulse once nothing it started runs, as Proton ends the session: a game's own
    /// launcher may start the game and be gone. `false`: it did not start.
    pub fn start(self, cx: &mut App) -> bool {
        let game = match agent::start(self.command) {
            Ok(game) => game,
            Err(e) => {
                log::warn!("the game {} did not start: {e:#}", self.exe.display());
                return false;
            }
        };
        cx.spawn(async move |cx| {
            let ended = match game {
                Some(game) => game.ended().await,
                None => return log::warn!("the game cannot be followed; Impulse stays"),
            };
            match ended {
                Ok(()) => cx.update(|cx| cx.quit()),
                Err(e) => log::warn!("the game cannot be followed; Impulse stays: {e:#}"),
            }
        })
        .detach();
        true
    }
}
