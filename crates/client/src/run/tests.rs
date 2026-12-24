use std::{
    path::{Path, PathBuf},
    sync::{
        Arc,
        atomic::{AtomicUsize, Ordering},
    },
};

use futures::{
    FutureExt,
    executor::block_on,
    future::{BoxFuture, Either, select},
};
use model::{Attach, Origin, Pick, Runner, Target, Text};

use super::*;

#[derive(Default)]
struct Probe {
    readied: AtomicUsize,
    attached: AtomicUsize,
    writes: AtomicUsize,
    stops: AtomicUsize,
    accept: bool,
}

struct Prepared(Arc<Probe>);
struct Prepare(Arc<Probe>);

impl Runner for Prepare {
    fn prepare(&self) -> BoxFuture<'_, Result<Box<dyn Attach>>> {
        let prepared: Box<dyn Attach> = Box::new(Prepared(self.0.clone()));
        async move { Ok(prepared) }.boxed()
    }
}

impl Attach for Prepared {
    fn before_start(&self, _: &Origin, _: &Path) -> BoxFuture<'static, Result<Option<Box<dyn Send>>>> {
        self.0.readied.fetch_add(1, Ordering::SeqCst);
        async { Ok(None) }.boxed()
    }

    fn attach(self: Box<Self>, _: Process, _: Option<u32>) -> BoxFuture<'static, Result<Live>> {
        self.0.attached.fetch_add(1, Ordering::SeqCst);
        async move {
            if !self.0.accept {
                return Err(Failure::new(FailureKind::Refused));
            }
            Ok(Live { session: self, events: futures::stream::empty().boxed() })
        }
        .boxed()
    }
}

impl model::Session for Prepared {
    fn set<'a>(&'a self, _: &'a str, _: f64) -> BoxFuture<'a, Result<()>> {
        self.0.writes.fetch_add(1, Ordering::SeqCst);
        async { Ok(()) }.boxed()
    }

    fn stop(&self) -> BoxFuture<'_, Result<()>> {
        self.0.stops.fetch_add(1, Ordering::SeqCst);
        async { Ok(()) }.boxed()
    }

    fn position(&self) -> BoxFuture<'_, Result<[f64; 3]>> {
        unreachable!()
    }

    fn teleport<'a>(&'a self, _: [f64; 3], _: &'a (dyn Fn() -> bool + Sync)) -> BoxFuture<'a, Result<()>> {
        unreachable!()
    }
}

/// A run of this test process as the game, younger than `minimum_age` counts as starting up.
fn of_me(probe: &Arc<Probe>, origin: Origin, launch: Launch, minimum_age: Duration) -> (Install, Plan) {
    let me = std::env::current_exe().unwrap();
    let image = Some(me.file_name().unwrap().to_string_lossy().into_owned());
    let target = Target { image, minimum_age, pick: Pick::Biggest, arguments: None };
    let location = PathBuf::from(me.parent().unwrap());
    let install = Install::new(origin, location);
    let runner = Arc::new(Prepare(probe.clone()));
    (install, Plan { target, launch, launch_arguments: None, launch_within: None, rival: None, runner })
}

fn at(install: Install) -> Site {
    Site { install, matched: None, except: Vec::new(), process: None, under_way: false }
}

fn start_of(run: (Install, Plan)) -> Failure {
    block_on(start(at(run.0), run.1, |_| {})).err().unwrap()
}

#[test]
fn a_running_game_is_refused_untouched_when_the_run_must_start_it() {
    let probe = Arc::new(Probe::default());
    let me = std::env::current_exe().unwrap();
    let run = |launch, minimum_age| of_me(&probe, Origin::Picked(me.clone()), launch, minimum_age);

    // Younger than the rule's age, and still refused.
    let refused = start_of(run(Launch::Required, Duration::from_secs(3600)));
    assert_eq!(refused.kind, FailureKind::Restart);
    assert_eq!((probe.readied.load(Ordering::SeqCst), probe.attached.load(Ordering::SeqCst)), (0, 0));

    let attached = start_of(run(Launch::Start, Duration::ZERO));
    assert_eq!(attached.kind, FailureKind::Refused, "a run that may attach does");
    assert_eq!((probe.readied.load(Ordering::SeqCst), probe.attached.load(Ordering::SeqCst)), (0, 1));
}

#[test]
fn cancelling_while_waiting_releases_the_prepared_trainer() {
    let probe = Arc::new(Probe::default());
    let (install, plan) = of_me(&probe, Origin::Picked(std::env::current_exe().unwrap()), Launch::User, Duration::MAX);
    let mut stages = Vec::new();
    assert!(start(at(install), plan, |stage| stages.push(stage)).now_or_never().is_none());
    assert_eq!(stages, [Stage::Preparing, Stage::WaitingForGame]);
    assert_eq!(probe.attached.load(Ordering::SeqCst), 0);
    assert_eq!(Arc::strong_count(&probe), 1);
}

#[test]
fn a_game_still_starting_up_is_waited_for_not_started_again() {
    let probe = Arc::new(Probe::default());
    // Age beyond what this test process has already accumulated so settled() must wait for it.
    let me = agent::of(std::process::id()).unwrap();
    let now_unix = std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap();
    let now_ticks = (now_unix.as_nanos() / 100) as u64 + 116_444_736_000_000_000;
    let age = Duration::from_nanos(now_ticks.saturating_sub(me.created).saturating_mul(100));
    let origin = Origin::Launcher(model::StoreId::parse("itch:0").unwrap());
    let started = std::time::Instant::now();
    let attached = start_of(of_me(&probe, origin, Launch::Start, age + Duration::from_millis(700)));
    assert!(started.elapsed() >= Duration::from_millis(600), "settled must wait for minimum_age");
    assert_eq!(attached.kind, FailureKind::Refused);
    assert_eq!((probe.readied.load(Ordering::SeqCst), probe.attached.load(Ordering::SeqCst)), (0, 1));
}

#[test]
fn a_game_the_user_starts_is_not_waited_for_when_it_is_not_running() {
    let probe = Arc::new(Probe::default());
    let origin = Origin::Launcher(model::StoreId::parse("itch:0").unwrap());
    let (install, mut plan) = of_me(&probe, origin, Launch::User, Duration::ZERO);
    plan.target.image = Some("not-running-anywhere.exe".into());
    assert_eq!(start_of((install, plan)).kind, FailureKind::ExternalLaunch);
    assert_eq!((probe.readied.load(Ordering::SeqCst), probe.attached.load(Ordering::SeqCst)), (0, 0));
}

#[test]
fn a_game_under_way_is_waited_for_and_never_started() {
    let probe = Arc::new(Probe::default());
    let of = |launch| {
        let (install, mut plan) = of_me(&probe, Origin::Launcher(model::StoreId::parse("itch:0").unwrap()), launch, Duration::ZERO);
        plan.target.image = Some("not-running-anywhere.exe".into());
        start(Site { under_way: true, ..at(install) }, plan, |stage| assert_ne!(stage, Stage::Launching)).boxed()
    };
    let moment = unblock(|| std::thread::sleep(Duration::from_millis(300)));
    assert!(matches!(block_on(select(of(Launch::Start), moment)), Either::Right(_)), "still waiting");
    assert_eq!(probe.readied.load(Ordering::SeqCst), 0);
    assert_eq!(block_on(of(Launch::Required)).err().unwrap().kind, FailureKind::Restart, "it came without the trainer's launch");
}

#[test]
fn a_game_that_never_came_keeps_who_was_to_start_it() {
    let me = std::env::current_exe().unwrap();
    let (install, mut plan) = of_me(&Arc::default(), Origin::Picked(me), Launch::Start, Duration::ZERO);
    plan.target.image = Some("not-running-anywhere.exe".into());
    let late = block_on(programs::absent(rule(&plan.target, &at(install)), FailureKind::NotRunning, STARTED_WITHIN));
    assert_eq!((late.kind, late.detail.as_str()), (FailureKind::NotRunning, "the game did not start in 180 s"));
}

#[test]
fn a_chosen_program_is_attached_to_whatever_the_trainer_names() {
    let probe = Arc::new(Probe::default());
    let (install, mut plan) = of_me(&probe, Origin::Launcher(model::StoreId::parse("itch:0").unwrap()), Launch::User, Duration::ZERO);
    let me = plan.target.image.replace("not-running-anywhere.exe".into()).unwrap();
    plan.target.arguments = Some("--no-such-argument".into());
    let chosen = Site { except: vec![me.to_lowercase()], process: Some(me.to_uppercase().into()), ..at(install) };
    assert_eq!(block_on(start(chosen, plan, |_| {})).err().unwrap().kind, FailureKind::Refused, "it went on to attach");
    assert_eq!(probe.attached.load(Ordering::SeqCst), 1);
}

#[test]
fn a_rival_that_is_not_running_changes_nothing() {
    let probe = Arc::new(Probe::default());
    let me = std::env::current_exe().unwrap();
    let stages = |rival: Option<Rival>| {
        let (install, mut plan) = of_me(&probe, Origin::Picked(me.clone()), Launch::Start, Duration::ZERO);
        plan.rival = rival;
        let mut seen = Vec::new();
        let failed = block_on(start(at(install), plan, |stage| seen.push(stage))).err().unwrap();
        assert_eq!(failed.kind, FailureKind::Refused, "the run went on to attach");
        seen
    };
    let absent = Rival { name: Text::Plain("Nothing".into()), images: vec![r"C:\no-such-impulse-rival\app-*\rival.exe".into()] };
    let expected = [Stage::Preparing, Stage::WaitingForGame, Stage::Attaching];
    assert_eq!(stages(None), expected);
    assert_eq!(stages(Some(absent.clone())), expected);
    assert!(close(&absent).is_ok(), "nothing to end");
}

#[test]
fn trainer_end_is_not_process_exit_and_quit_cannot_count_a_stopped_game_twice() {
    let probe = Arc::new(Probe { accept: true, ..Probe::default() });
    let (install, plan) = of_me(&probe, Origin::Picked(std::env::current_exe().unwrap()), Launch::User, Duration::ZERO);
    let (mut game, mut trainer) = block_on(start(at(install), plan, |_| {})).unwrap();
    assert_eq!(game.process, agent::of(std::process::id()).unwrap());
    assert!(block_on(trainer.events.next()).is_none());
    assert!(!game.has_exited());
    assert!(game.close().is_some());
    block_on(trainer.session.stop()).unwrap();
    assert_eq!(game.close(), None);
}

#[test]
fn either_trainer_can_leave_and_rejoin_the_same_game() {
    for (first, second) in [(Launch::Start, Launch::User), (Launch::User, Launch::Start)] {
        let probe = || Arc::new(Probe { accept: true, ..Probe::default() });
        let (a, b) = (probe(), probe());
        let me = std::env::current_exe().unwrap();
        let plan = |probe, launch| of_me(probe, Origin::Picked(me.clone()), launch, Duration::ZERO);
        let (install, start_a) = plan(&a, first);
        let (mut game, one) = block_on(start(at(install.clone()), start_a, |_| {})).unwrap();
        let join = |plan| block_on(join(game.process.clone(), at(install.clone()), plan, |_| {}));
        assert_eq!(join(plan(&b, Launch::Required).1).err().unwrap().kind, FailureKind::Restart);
        block_on(one.session.set("same", 1.)).unwrap();
        let two = join(plan(&b, second).1).unwrap();
        block_on(one.session.stop()).unwrap();
        drop(one);
        assert!(!game.has_exited());
        assert_eq!(b.stops.load(Ordering::SeqCst), 0);
        block_on(two.session.set("same", 2.)).unwrap();
        let again = join(plan(&a, first).1).unwrap();
        block_on(two.session.stop()).unwrap();
        block_on(again.session.set("same", 3.)).unwrap();
        block_on(again.session.stop()).unwrap();
        for (probe, count) in [(&a, 2), (&b, 1)] {
            assert_eq!(probe.readied.load(Ordering::SeqCst), 0);
            assert_eq!(probe.attached.load(Ordering::SeqCst), count);
            assert_eq!(probe.writes.load(Ordering::SeqCst), count);
            assert_eq!(probe.stops.load(Ordering::SeqCst), count);
        }
        assert!(game.close().is_some());
        assert_eq!(game.close(), None);
    }
}

#[test]
fn a_join_never_starts_and_attaches_only_the_exact_process() {
    let probe = Arc::new(Probe { accept: true, ..Probe::default() });
    let me = std::env::current_exe().unwrap();
    let (install, plan) = of_me(&probe, Origin::Launcher(model::StoreId::parse("itch:0").unwrap()), Launch::Start, Duration::ZERO);
    let process = agent::of(std::process::id()).unwrap();
    let mut stages = Vec::new();
    let join = |process: Process, plan: Plan, stages: &mut Vec<Stage>| {
        block_on(join(process, at(install.clone()), plan, |stage| stages.push(stage))).err().map(|failure| failure.kind)
    };
    assert_eq!(join(process.clone(), plan, &mut stages), None);
    assert_eq!(stages, [Stage::Preparing, Stage::WaitingForGame, Stage::Attaching]);
    assert_eq!((probe.readied.load(Ordering::SeqCst), probe.attached.load(Ordering::SeqCst)), (0, 1));

    let again = |image: Option<String>, launch| {
        let (_, mut plan) = of_me(&probe, Origin::Picked(me.clone()), launch, Duration::ZERO);
        plan.target.image = image.or(plan.target.image);
        plan
    };
    let other = Process { created: process.created + 1, ..process.clone() };
    assert_eq!(join(other, again(None, Launch::User), &mut stages), Some(FailureKind::GameExited));
    let moved = Process { path: PathBuf::from(r"C:\elsewhere\other.exe"), ..process.clone() };
    assert_eq!(join(moved, again(None, Launch::User), &mut stages), Some(FailureKind::GameExited));
    let wrong = again(Some("not-running-anywhere.exe".into()), Launch::User);
    assert_eq!(join(process.clone(), wrong, &mut stages), Some(FailureKind::GameNotFound));
    assert_eq!(join(process, again(None, Launch::Required), &mut stages), Some(FailureKind::Restart));
    assert_eq!((probe.readied.load(Ordering::SeqCst), probe.attached.load(Ordering::SeqCst)), (0, 1), "nothing else attached");
}

#[test]
fn cancelling_a_join_while_the_game_is_young_releases_the_prepared_trainer() {
    let probe = Arc::new(Probe::default());
    let (install, plan) = of_me(&probe, Origin::Picked(std::env::current_exe().unwrap()), Launch::User, Duration::MAX);
    let process = agent::of(std::process::id()).unwrap();
    let mut stages = Vec::new();
    assert!(join(process, at(install), plan, |stage| stages.push(stage)).now_or_never().is_none());
    assert_eq!(stages, [Stage::Preparing, Stage::WaitingForGame]);
    assert_eq!(probe.attached.load(Ordering::SeqCst), 0);
    assert_eq!(Arc::strong_count(&probe), 1);
}

#[test]
fn a_game_is_the_same_install_by_its_folders_not_its_launcher() {
    let probe = Arc::new(Probe { accept: true, ..Probe::default() });
    let (install, plan) = of_me(&probe, Origin::Picked(std::env::current_exe().unwrap()), Launch::User, Duration::ZERO);
    let (game, _) = block_on(start(at(install.clone()), plan, |_| {})).unwrap();
    let borrowed = Install { origin: Origin::Launcher(model::StoreId::parse("itch:0").unwrap()), ..install.clone() };
    assert!(game.same_install(&borrowed));
    let upper =
        Install { location: PathBuf::from(install.location.to_string_lossy().to_uppercase().replace("\\", "/")), ..install.clone() };
    assert!(game.same_install(&upper));
    assert!(!game.same_install(&Install { location: PathBuf::from(r"C:\elsewhere"), ..install.clone() }));
    assert!(!game.same_install(&Install { alternates: vec![PathBuf::from(r"C:\more")], ..install }));
}
