//! Finding or starting the game and attaching its trainer.

mod join;
mod policy;
mod programs;

use std::{
    sync::Arc,
    time::{Duration, Instant},
};

use blocking::unblock;
use futures::{FutureExt, StreamExt, channel::mpsc, future::Shared, stream::BoxStream};
use model::{Failure, FailureKind, Install, Launch, Live, Match, Plan, Process, Rival, Rule, Target, normalize_folder};

pub use join::join;
pub use policy::Denied;
pub(crate) use policy::admit;
pub use programs::programs;

type Result<T> = std::result::Result<T, Failure>;

// The launcher may open a window of its own first, where the user still has to press Play.
const STARTED_WITHIN: Duration = Duration::from_secs(180);

#[derive(Clone, Copy, Debug, PartialEq)]
pub enum Stage {
    Preparing,
    /// Another app the trainer must not run beside is open; the run waits for it to close.
    WaitingForApp,
    Launching,
    WaitingForGame,
    Attaching,
}

/// Where a trainer runs.
#[derive(Clone)]
pub struct Site {
    pub install: Install,
    /// What the trainer's record reads of it.
    pub matched: Option<Match>,
    /// The install's files that are other games (`Rule::except`).
    pub except: Vec<String>,
    /// The program to attach to in place of the one the trainer names, by its file name (`Game::process`).
    pub process: Option<Arc<str>>,
    /// Someone already started the game, maybe by a launcher of its own: it is waited for, never started.
    pub under_way: bool,
}

/// One process wait and one clock, independent of the trainer's event stream.
pub struct GameSession {
    pub process: Process,
    pub since: Instant,
    exit: Shared<agent::Exit>,
    closed: bool,
    install: Install,
}

impl GameSession {
    /// All listeners share one native wait on this process.
    pub fn exited(&self) -> impl Future<Output = ()> + use<> {
        self.exit.clone().map(drop)
    }

    pub fn has_exited(&self) -> bool {
        self.exited().now_or_never().is_some()
    }

    /// Whether `install` is the one this game started from: the same folders, whatever launcher recorded it.
    pub fn same_install(&self, install: &Install) -> bool {
        (self.install.location == install.location && self.install.alternates == install.alternates)
            || folders(&self.install) == folders(install)
    }

    /// Stop, process exit and quit can all close the same play.
    pub fn close(&mut self) -> Option<u64> {
        if std::mem::replace(&mut self.closed, true) {
            return None;
        }
        Some(self.since.elapsed().as_secs())
    }
}

fn folders(install: &Install) -> (String, Vec<String>) {
    let mut alternates: Vec<String> = install.alternates.iter().map(|folder| normalize_folder(folder)).collect();
    alternates.sort();
    alternates.dedup();
    (normalize_folder(&install.location), alternates)
}

/// Waits (on the rival's own close) until none of `rival` runs.
async fn wait_for_rival(rival: Option<&Rival>, stage: &mut impl FnMut(Stage)) -> Result<()> {
    let Some(rival) = rival else {
        return Ok(());
    };
    loop {
        let rival = rival.clone();
        let open = unblock(move || agent::all(&rival)).await?;
        if open.is_empty() {
            return Ok(());
        }
        stage(Stage::WaitingForApp);
        unblock(move || agent::exit(&open)).await?.await;
    }
}

/// Dropping the future abandons the start. A trainer already in the game ends with its session.
pub async fn start(site: Site, plan: Plan, mut stage: impl FnMut(Stage)) -> Result<(GameSession, Live)> {
    let rule = rule(&plan.target, &site);
    let Site { install, matched, under_way, .. } = site;
    let (build, app) = matched.map_or((None, None), |matched| (matched.build, matched.app));
    stage(Stage::Preparing);
    let prepared = plan.runner.prepare().await?;

    wait_for_rival(plan.rival.as_ref(), &mut stage).await?;

    let required = plan.launch == Launch::Required;
    let mut running_now = rule.clone();
    // A game the run must start counts at any age: one started a moment ago runs all the same.
    if required {
        running_now.target.minimum_age = Duration::ZERO;
    }
    // Still starting up, it is waited for, never started a second time.
    stage(Stage::WaitingForGame);
    let running = agent::settled(&running_now).await?;
    // The launch guard stays through attach, including a failed attach.
    let mut _ready = None;
    let process = match running {
        _ if required && (running.is_some() || under_way) => return Err(Failure::new(FailureKind::Restart)),
        Some(process) => process,
        None if plan.launch == Launch::User => return Err(Failure::new(FailureKind::ExternalLaunch)),
        None if under_way => {
            log::info!("waiting for {} in {}", rule.target.image.as_deref().unwrap_or("any program"), rule.location.display());
            // Its launcher may stay open for as long as the user likes.
            agent::wait(&rule, Duration::MAX).await?.ok_or_else(|| Failure::new(FailureKind::NotRunning))?
        }
        None => {
            let ready = prepared.before_start(&install.origin, &rule.location).await?;
            stage(Stage::Launching);
            let (origin, location, arguments) = (install.origin.clone(), rule.location.clone(), plan.launch_arguments);
            // The launch call holds the stand-in until it returns, even when the run is dropped meanwhile.
            let launched =
                unblock(move || launchers::start(&origin, &location, app.as_deref(), arguments.as_deref()).map(|on| (ready, on)));
            let started;
            (_ready, started) = launched.await?;
            stage(Stage::WaitingForGame);
            let within = plan.launch_within.map_or(STARTED_WITHIN, |own| own.max(STARTED_WITHIN));
            // Its timeout says who was to start the game.
            let kind = if started { FailureKind::NotStarted } else { FailureKind::NotRunning };
            match agent::wait(&rule, within).await? {
                Some(process) => process,
                None => return Err(programs::absent(rule, kind, within).await),
            }
        }
    };

    let found = process.clone();
    let mut exit = unblock(move || {
        // Hotkeys and the overlay cannot reach an elevated game from a plain process.
        if agent::needs_elevation(&found) {
            return Err(Failure::new(FailureKind::Elevation));
        }
        Ok(agent::exit(&[found])?)
    })
    .await?;
    stage(Stage::Attaching);
    let trainer = prepared.attach(process.clone(), build).await?;
    if (&mut exit).now_or_never().is_some() {
        return Err(Failure::new(FailureKind::GameExited));
    }
    let game = GameSession { process, exit: exit.shared(), since: Instant::now(), closed: false, install };
    Ok((game, trainer))
}

/// The game alone through its launcher, as the user would start it (blocking): for a trainer that attaches only then.
pub fn start_game(Site { install, matched, .. }: &Site) -> Result<()> {
    let app = matched.as_ref().and_then(|matched| matched.app.as_deref());
    let started = launchers::start(&install.origin, &install.location, app, None)?;
    let none = || Failure { detail: "no launcher here starts the game".into(), ..Failure::new(FailureKind::LaunchFailed) };
    started.then_some(()).ok_or_else(none)
}

/// The process `target` names at a `Site`, or the program the user chose there.
pub fn rule(target: &Target, Site { install, except, process, .. }: &Site) -> Rule {
    let (target, except) = match process {
        Some(name) => (Target { image: Some(name.to_string()), arguments: None, ..target.clone() }, Vec::new()),
        None => (target.clone(), except.clone()),
    };
    Rule { target, location: install.location.clone(), alternates: install.alternates.clone(), except }
}

/// Whether `rule`'s process runs now, then each change, at any age; dropping the stream stops the watch. For a
/// trainer that attaches only to a game the user started: Attach waits for it.
pub fn seen(rule: Rule) -> Result<BoxStream<'static, Option<Process>>> {
    let (sender, receiver) = mpsc::unbounded();
    let watch = agent::watch(rule, move |process| sender.unbounded_send(process).is_ok())?;
    Ok(receiver
        .map(move |process| {
            // The stream holds the watch: it ends with it.
            let _held = &watch;
            process
        })
        .boxed())
}

/// Ends the processes of `rival` (blocking), as the user asked while a run waits for them to close.
pub fn close(rival: &Rival) -> Result<()> {
    Ok(agent::end(&agent::all(rival)?)?)
}

#[cfg(test)]
mod tests;
