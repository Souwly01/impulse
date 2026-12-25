use std::path::PathBuf;

use client::library::GameId;
use gpui_kit::App;

/// The game a launcher's wrapper handed to Impulse (`--game`), not started yet: `start` starts it and ends Impulse
/// with it.
pub struct Hosted {
    pub exe: PathBuf,
    pub start: Box<dyn FnOnce(&mut App) -> bool>,
}

/// The game a start continues, as `app` names it.
pub enum Pending {
    /// By id: a restart as administrator.
    Game(GameId),
    /// By its executable: a launcher's wrapper started Impulse in the game's place; the library says which game it is.
    Exe(PathBuf),
}

/// What `app` knows of administrator rights: a game run as administrator is attached only by an Impulse that runs as one.
pub struct Elevation {
    /// Impulse runs as administrator.
    pub elevated: bool,
    /// The game a restart as administrator starts once the library lists it.
    pub resume: Option<Pending>,
    /// Started once the startup notices before the update's let it, then resumed as `resume` is.
    pub hosted: Option<Hosted>,
    /// Starts Impulse again as administrator to launch `game` (blocking: UAC's prompt); `false` when the user declined.
    pub restart: fn(&GameId) -> anyhow::Result<bool>,
}
