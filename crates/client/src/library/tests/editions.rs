//! Several games of one title in an install: one row, each with its own trainer and tables once picked.

use super::*;
use crate::library::sources;

const ONE: &str = r"game\me1\one.exe";
const TWO: &str = r"game\me2\two.exe";

fn part(id: &str, edition: Option<&str>, exe: &str, builds: &[u32]) -> model::Game {
    model::Game { edition: edition.map(str::to_owned), exe: Some(exe.into()), ..record(id, "t", "steam:1", Some(builds)) }
}

/// Two editions, the second ranked first by the scan.
fn trilogy() -> Arc<Vec<model::Game>> {
    Arc::new(vec![part("wand:1", Some("ME1"), r"Game\ME1\One.exe", &[5]), part("wand:2", Some("ME2"), r"Game/ME2/Two.exe", &[6])])
}

fn steam(all: &[model::Game], ids: &[usize]) -> Found {
    let matches: Vec<_> = ids.iter().map(|&at| (&all[at].id, Some(5 + at as u32))).collect();
    found(Origin::Launcher(StoreId::parse("steam:1").unwrap()), r"C:\games\trilogy", &matches)
}

fn picked(all: &[model::Game], exe: &str, ids: &[usize]) -> Found {
    Found { install: Install::new(Origin::Picked(exe.into()), r"D:\copy".into()), ..steam(all, ids) }
}

fn table_choice(id: &str) -> Choice {
    Choice::imported(&imports::table(id, id))
}

struct Case {
    all: Arc<Vec<model::Game>>,
    library: Library,
    selections: Selections,
    paths: Paths,
    imports: Vec<Imported>,
}

impl Case {
    fn new(tag: &str, all: Arc<Vec<model::Game>>, found: Vec<Found>) -> Self {
        let paths = temp_paths(tag);
        let imports = ["ce:one", "ce:two"].map(|id| imports::table(id, id)).into();
        let library = list(&all, found, Vec::new(), Vec::new(), &paths);
        let mut case = Self { all, library, selections: Selections::load(&paths), paths, imports };
        case.select();
        case
    }

    fn select(&mut self) -> Vec<GameId> {
        let on = [engine(), table_choice("ce:one").offer.engine];
        self.library.select(&mut self.selections, &self.imports, &on)
    }

    fn rescan(&mut self, found: Vec<Found>) {
        self.library = list(&self.all, found, Vec::new(), Vec::new(), &self.paths);
        self.selections = Selections::load(&self.paths);
        self.select();
    }

    fn game(&self) -> &Game {
        assert_eq!(self.library.games().len(), 1);
        &self.library.games()[0]
    }

    fn pick(&mut self, edition: &str) -> Vec<GameId> {
        let (id, was) = (self.game().id.clone(), self.game().edition_used().unwrap());
        self.selections.use_edition(&id, &was, edition);
        self.select()
    }

    fn choose(&mut self, choice: &Choice) {
        let (id, edition) = (self.game().id.clone(), self.game().edition());
        self.selections.choose(&id, edition.as_deref(), choice);
        self.select();
    }

    /// The record shown, the build its trainer meets, the table in use and the others offered.
    fn state(&self) -> (String, Option<u32>, Option<String>, Vec<String>) {
        let game = self.game();
        let tab = game.tabs.iter().find(|tab| tab.engine == table_choice("ce:one").offer.engine);
        let names = |choice: &Choice| choice.names().to_string();
        (
            game.record_id().unwrap().to_string(),
            game.target().unwrap().matched.unwrap().build,
            tab.and_then(|tab| tab.current.as_ref()).map(names),
            tab.map(|tab| tab.kept.iter().map(names).collect()).unwrap_or_default(),
        )
    }
}

impl Drop for Case {
    fn drop(&mut self) {
        let _ = fs::remove_dir_all(self.paths.installs().parent().unwrap());
    }
}

fn state(record: &str, build: u32, table: Option<&str>, kept: &[&str]) -> (String, Option<u32>, Option<String>, Vec<String>) {
    (record.into(), Some(build), table.map(str::to_owned), kept.iter().map(|&id| id.to_owned()).collect())
}

/// A row of its source list: whether it is of the install not in use, its edition and its name.
type Row = (bool, Option<String>, String);

/// The rows of its source list, and the one in use.
fn rows(case: &Case) -> (Vec<Row>, usize) {
    let rows = case.library.sources(case.game());
    let current = rows.iter().position(|row| row.current).unwrap();
    (rows.into_iter().map(|row| (row.other, row.edition, row.name)).collect(), current)
}

#[test]
fn an_edition_picked_brings_its_own_trainer_and_table_and_the_other_ones_come_back() {
    let all = trilogy();
    let mut case = Case::new("editions", all.clone(), vec![steam(&all, &[1, 0])]);
    assert_eq!(case.state(), state("wand:2", 6, None, &[]), "until one is picked, the scan's first");
    assert!(case.game().target().unwrap().except.is_empty() && !case.paths.selection().exists());
    case.choose(&table_choice("ce:two"));

    assert_eq!(case.pick(ONE), [case.game().id.clone()], "another trainer: its copy is asked for");
    assert_eq!(case.state(), state("wand:1", 5, None, &["ce:two"]), "no table yet; the other's is offered");
    assert_eq!(case.game().target().unwrap().except, [TWO]);
    assert_eq!(case.game().edition_name(), Some("ME1"));
    case.choose(&table_choice("ce:one"));
    case.pick(TWO);
    assert_eq!(case.state(), state("wand:2", 6, Some("ce:two"), &["ce:one"]));
    assert_eq!(case.game().target().unwrap().except, [ONE]);
    case.pick(ONE);
    case.rescan(vec![steam(&all, &[1, 0])]);
    assert_eq!(case.state(), state("wand:1", 5, Some("ce:one"), &["ce:two"]), "kept for the next start");

    // The other's table, picked by hand, is this one's too.
    case.choose(&table_choice("ce:two"));
    case.pick(TWO);
    case.pick(ONE);
    assert_eq!(case.state(), state("wand:1", 5, Some("ce:two"), &["ce:one"]));
}

#[test]
fn a_table_taken_off_leaves_every_edition_and_comes_back_to_the_ones_that_had_it() {
    let all = trilogy();
    let mut case = Case::new("editions-removed", all.clone(), vec![steam(&all, &[1, 0])]);
    case.choose(&table_choice("ce:two"));
    case.pick(ONE);
    case.choose(&table_choice("ce:one"));
    case.choose(&table_choice("ce:two"));
    let id = case.game().id.clone();
    let two = table_choice("ce:two");
    let removed = case.selections.remove(&id, &two.offer.engine, two.names()).unwrap();
    case.select();
    assert_eq!(case.state(), state("wand:1", 5, Some("ce:one"), &[]));
    case.pick(TWO);
    assert_eq!(case.state(), state("wand:2", 6, None, &["ce:one"]), "never another edition's in its place");
    case.selections.restore(removed);
    case.select();
    assert_eq!(case.state(), state("wand:2", 6, Some("ce:two"), &["ce:one"]));
    case.pick(ONE);
    assert_eq!(case.state(), state("wand:1", 5, Some("ce:two"), &["ce:one"]));
    case.selections.purge(two.names());
    case.pick(TWO);
    assert_eq!(case.state(), state("wand:2", 6, None, &["ce:one"]));
}

#[test]
fn an_edition_gone_from_the_install_leaves_the_one_there_with_its_own_table_and_comes_back() {
    let all = trilogy();
    let mut case = Case::new("editions-gone", all.clone(), vec![steam(&all, &[1, 0])]);
    case.choose(&table_choice("ce:two"));
    case.pick(ONE);
    case.choose(&table_choice("ce:one"));
    case.rescan(vec![steam(&all, &[1])]);
    assert_eq!(case.state(), state("wand:2", 6, Some("ce:two"), &["ce:one"]));
    assert!(case.game().target().unwrap().except.is_empty());
    case.rescan(vec![steam(&all, &[1, 0])]);
    assert_eq!(case.state(), state("wand:1", 5, Some("ce:one"), &["ce:two"]));
}

#[test]
fn a_trainer_of_another_edition_chosen_before_editions_is_that_ones() {
    let all = trilogy();
    let mut case = Case::new("editions-before", all.clone(), vec![steam(&all, &[1, 0])]);
    case.choose(&Choice::record(&all[0]).unwrap());
    assert_eq!(case.game().edition_used().as_deref(), Some(ONE));
    assert_eq!(case.game().edition_of(&all[0].id).unwrap().record.id, all[0].id);
    assert_eq!(rows(&case).1, 0);
    case.pick(TWO);
    assert!(case.game().trainer_from().is_none() && case.game().offer().unwrap().id == all[1].id);
    case.pick(ONE);
    assert!(case.game().trainer_from().is_none() && case.game().offer().unwrap().id == all[0].id);
}

#[test]
fn the_menu_lists_each_edition_once_and_a_picked_executable_names_the_file_that_starts() {
    let mut all = trilogy();
    // The same file again: no row of its own.
    Arc::make_mut(&mut all).push(part("wand:3", Some("ME1, old"), r"Game\ME1\One.exe", &[]));
    let mut case = Case::new("editions-menu", all.clone(), vec![steam(&all, &[1, 0, 2])]);
    let store = |edition: &str, label: &str| (false, Some(edition.to_owned()), label.to_owned());
    assert!(rows(&case) == (vec![store(ONE, "STEAM ME1"), store(TWO, "STEAM ME2")], 1));

    let id = case.game().id.clone();
    let mut picks = Picked::load(&case.paths);
    let custom = picked(&all, r"D:\copy\Game\ME1\One.exe", &[0, 1]);
    case.library.pick(&id, custom, &mut picks, &mut case.selections);
    case.select();
    assert_eq!(case.state(), state("wand:1", 5, None, &[]), "the executable picked picks its edition");
    let exe = store;
    let other = |edition: &str, label: &str| (true, Some(edition.to_owned()), label.to_owned());
    let (listed, current) = rows(&case);
    assert_eq!(listed, [other(ONE, "STEAM ME1"), other(TWO, "STEAM ME2"), exe(ONE, "One.exe ME1"), exe(TWO, "Two.exe ME2")]);
    assert_eq!(current, 2);
    let starts: Vec<_> = case.library.sources(case.game()).into_iter().map(|row| (row.own, row.exes[0].clone())).collect();
    assert_eq!(starts[1], (false, r"C:\games\trilogy\Game/ME2/Two.exe".into()));
    assert_eq!(starts[3], (true, r"D:\copy\Game/ME2/Two.exe".into()));
    let game = case.game();
    let install = game.install.as_ref().unwrap();
    assert!(game.edition_exe(install, ONE).is_none(), "the one that starts already");
    assert_eq!(game.edition_exe(install, TWO), Some((r"D:\copy\Game/ME2/Two.exe".into(), all[1].id.clone())));
    assert!(game.edition_exe(game.other.as_ref().unwrap(), TWO).is_none(), "a launcher starts its own");

    case.library.switch(&id, &mut picks);
    case.select();
    assert_eq!((case.state(), case.game().store.as_deref()), (state("wand:1", 5, None, &[]), Some("STEAM")), "still the one picked");
}

#[test]
fn only_a_program_inside_the_install_starts_in_place_of_a_picked_one() {
    for (exe, starts) in [(r"Two.exe", true), (r"..\Two.exe", false), (r"C:\Windows\Two.exe", false), ("two.dll", false)] {
        let all = Arc::new(vec![part("wand:1", None, "One.exe", &[5]), part("wand:2", Some("2"), exe, &[6])]);
        let case = Case::new("editions-inside", all.clone(), vec![picked(&all, r"D:\copy\One.exe", &[0, 1])]);
        let game = case.game();
        let file = model::normalize_folder(Path::new(exe));
        assert_eq!(game.edition_exe(game.install.as_ref().unwrap(), &file).is_some(), starts, "{exe}");
    }
    let all = trilogy();
    // Its record's own file is gone: one game, as before.
    let mut alone = picked(&all, r"D:\copy\Game\ME1\One.exe", &[1, 0]);
    alone.matches[0].build = None;
    let case = Case::new("editions-alone", all.clone(), vec![alone]);
    assert!(rows(&case) == (vec![(false, None, "One.exe".into())], 0));
    // A launcher picked by hand starts whichever is in use.
    let case = Case::new("editions-launcher", all.clone(), vec![picked(&all, r"D:\copy\Launcher.exe", &[1, 0])]);
    assert!(case.game().edition_exe(case.game().install.as_ref().unwrap(), ONE).is_none());
}

#[test]
fn the_file_a_launcher_starts_by_default_is_an_edition_too_and_a_record_finds_the_row_that_shows_it() {
    let all = trilogy();
    let mut launcher = steam(&all, &[1, 0]);
    launcher.install.exe = Some(r"Game\ME2\Two.exe".into());
    let copy = Found { install: Install::new(Origin::Picked(r"D:\copy\Two.exe".into()), r"D:\copy".into()), ..steam(&all, &[1]) };
    let mut case = Case::new("editions-default", all.clone(), vec![launcher, copy]);
    let [trilogy, alone] = [0, 1].map(|at| case.library.games()[at].id.clone());
    assert_eq!(case.library.games()[0].edition_at(Path::new(r"C:\games\trilogy\Game\ME2\Two.exe")).as_deref(), Some(TWO));
    assert_eq!(case.library.row_of(&all[1].id), Some(&trilogy));
    case.selections.use_edition(&trilogy, TWO, ONE);
    case.select();
    assert_eq!(case.library.row_of(&all[1].id), Some(&alone));
    assert_eq!(case.library.row_of(&all[0].id), Some(&trilogy));
}

#[test]
fn a_games_files_told_apart_by_nothing_and_another_stores_are_one_game() {
    let same = [part("wand:1", None, "a.exe", &[5]), part("wand:2", None, "b.exe", &[6])];
    let stores = [
        part("wand:1", Some("A"), "a.exe", &[5]),
        model::Game { store_ids: vec![StoreId::parse("epic:1").unwrap()], ..part("wand:2", Some("B"), "b.exe", &[6]) },
    ];
    for all in [Arc::new(same.to_vec()), Arc::new(stores.to_vec())] {
        let mut case = Case::new("editions-one", all.clone(), vec![steam(&all, &[1, 0])]);
        assert!(rows(&case) == (vec![(false, None, "STEAM".into())], 0));
        assert!(case.game().edition_name().is_none() && case.game().edition_of(&all[0].id).is_none());
        case.choose(&table_choice("ce:one"));
        let saved = fs::read_to_string(case.paths.selection()).unwrap();
        assert!(saved.contains("ce:one") && !saved.contains("edition"), "its file is as it was: {saved}");
    }
}

#[test]
fn an_install_split_by_title_later_keeps_the_edition_picked_with_its_own_title() {
    let all = trilogy();
    let mut case = Case::new("editions-split", all.clone(), vec![steam(&all, &[1, 0])]);
    let base = case.game().id.clone();
    case.pick(ONE);
    let mut split = all.as_ref().clone();
    split[1].title_id = "u".into();
    let split = Arc::new(split);
    let mut library = list(&split, vec![steam(&split, &[1, 0])], Vec::new(), Vec::new(), &case.paths);
    library.migrate(&mut Picked::load(&case.paths), &mut Links::maps(&case.paths), &mut case.selections);
    assert_eq!(library.moved_to(&base), Some(&base.member(title(&split[0]))));

    // Gone from the folder meanwhile, its title still has it.
    let mut case = Case::new("editions-split-gone", all.clone(), vec![steam(&all, &[1, 0])]);
    case.pick(ONE);
    let mut split = split.as_ref().clone();
    split.push(model::Game { title_id: "v".into(), ..part("wand:3", Some("ME3"), "three.exe", &[7]) });
    let split = Arc::new(split);
    let mut library = list(&split, vec![steam(&split, &[1, 2])], Vec::new(), Vec::new(), &case.paths);
    library.migrate(&mut Picked::load(&case.paths), &mut Links::maps(&case.paths), &mut case.selections);
    assert_eq!(library.moved_to(&base), Some(&base.member(title(&split[0]))));
}

#[test]
fn while_the_one_picked_is_gone_the_one_shown_still_keeps_off_its_neighbours() {
    let mut all = trilogy();
    Arc::make_mut(&mut all).push(part("wand:3", Some("ME3"), r"Game\ME3\Three.exe", &[7]));
    let mut case = Case::new("editions-fallback", all.clone(), vec![steam(&all, &[1, 0, 2])]);
    case.pick(ONE);
    case.rescan(vec![steam(&all, &[1, 2])]);
    assert_eq!(case.game().record_id(), Some(&all[1].id));
    assert_eq!(case.game().target().unwrap().except, [r"game\me3\three.exe"]);
    // A neighbour's trainer chosen for it may meet its own game.
    case.choose(&Choice::record(&all[2]).unwrap());
    assert!(case.game().target().unwrap().except.is_empty());
}

#[test]
fn a_picked_launchers_record_gone_from_the_folder_gives_way_to_the_edition_there() {
    let all = trilogy();
    let mut case = Case::new("editions-launcher-gone", all.clone(), vec![picked(&all, r"D:\copy\Launcher.exe", &[0, 1])]);
    case.choose(&table_choice("ce:one"));
    case.pick(TWO);
    case.pick(ONE);
    assert_eq!(case.state(), state("wand:1", 5, Some("ce:one"), &[]));
    // A replay leads with the record saved, there or not.
    let mut gone = picked(&all, r"D:\copy\Launcher.exe", &[0, 1]);
    gone.matches[0].build = None;
    case.rescan(vec![gone]);
    assert_eq!(case.state(), state("wand:2", 6, None, &["ce:one"]));
}

#[test]
fn an_executable_of_a_copy_with_one_edition_brings_its_record_and_outlives_another_preference() {
    let all = trilogy();
    let mut case = Case::new("editions-copy", all.clone(), vec![picked(&all, r"D:\copy\Game\ME2\Two.exe", &[1])]);
    case.choose(&table_choice("ce:two"));
    let id = case.game().id.clone();
    let mut picks = Picked::load(&case.paths);
    case.library.pick(&id, picked(&all, r"D:\copy\Game\ME1\One.exe", &[0]), &mut picks, &mut case.selections);
    assert_eq!(case.select(), std::slice::from_ref(&id), "another trainer: its copy is asked for");
    assert_eq!(case.state(), state("wand:1", 5, None, &["ce:two"]));
    let replayed =
        Pick { key: id, record: Some(all[0].id.clone()), found: Some(picked(&all, r"D:\copy\Game\ME1\One.exe", &[0])), used: true };
    case.library = list(&all, Vec::new(), vec![replayed], Vec::new(), &case.paths);
    case.select();
    assert_eq!(case.state(), state("wand:1", 5, None, &["ce:two"]));

    // The launcher's row was used as another edition since: the user's executable still runs its own.
    let mut case = Case::new("editions-exe-first", all.clone(), vec![picked(&all, r"D:\copy\Game\ME1\One.exe", &[0, 1])]);
    case.pick(TWO);
    assert_eq!(case.state(), state("wand:1", 5, None, &[]));
    assert_eq!(case.game().target().unwrap().except, [TWO]);
}

#[test]
fn a_game_added_again_by_another_edition_is_the_same_one_with_each_ones_table() {
    let all = trilogy();
    let (one, two) = (r"D:\copy\Game\ME1\One.exe", r"D:\copy\Game\ME2\Two.exe");
    let id = sources::added(&all, 1, Path::new(two));
    assert_eq!((&id, &id), (&sources::added(&all, 0, Path::new(one)), &GameId::exe(Path::new(one))));
    assert_eq!(sources::added(&all, 1, Path::new(one)), id, "the record picked was another edition's");
    let launcher = Path::new(r"D:\copy\Launcher.exe");
    assert_eq!(sources::added(&all, 1, launcher), GameId::exe(launcher));

    let add = |case: &mut Case, exe: &str, ids: &[usize]| {
        let pick = Pick { key: id.clone(), record: Some(all[ids[0]].id.clone()), found: Some(picked(&all, exe, ids)), used: true };
        case.library = list(&all, Vec::new(), vec![pick], Vec::new(), &case.paths);
        case.select();
        assert!(case.library.added(&id, &mut case.selections));
        case.select();
    };
    let mut case = Case::new("editions-again", all.clone(), Vec::new());
    add(&mut case, two, &[1, 0]);
    assert_eq!(case.game().target().unwrap().except, [ONE], "the one added is the one picked");
    case.choose(&table_choice("ce:two"));
    add(&mut case, one, &[0, 1]);
    assert_eq!(case.state(), state("wand:1", 5, None, &["ce:two"]));
    add(&mut case, two, &[1, 0]);
    assert_eq!(case.state(), state("wand:2", 6, Some("ce:two"), &[]));

    // From before editions: its table is of the executable that names it.
    case.selections = Selections::load(&temp_paths("editions-again"));
    case.selections.choose(&id, None, &table_choice("ce:one"));
    add(&mut case, two, &[1, 0]);
    assert_eq!(case.state(), state("wand:2", 6, None, &["ce:one"]));
    add(&mut case, one, &[0, 1]);
    assert_eq!(case.state(), state("wand:1", 5, Some("ce:one"), &[]));
}

#[test]
fn an_ordinary_game_added_keeps_its_own_key_and_saves_no_edition() {
    let all = Arc::new(vec![part("wand:1", None, "a.exe", &[5]), part("wand:2", None, "b.exe", &[6])]);
    let exe = r"D:\copy\b.exe";
    assert_eq!(sources::added(&all, 1, Path::new(exe)), GameId::exe(Path::new(exe)));
    let mut case = Case::new("editions-ordinary", all.clone(), vec![picked(&all, exe, &[1])]);
    let id = case.game().id.clone();
    assert!(!case.library.added(&id, &mut case.selections) && !case.paths.selection().exists());
}
