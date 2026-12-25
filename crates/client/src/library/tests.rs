mod collections;
mod editions;
mod imports;
mod search;
mod sources;

use std::{env, fs, path::PathBuf, process};

use model::{AppKind, StoreId};

use super::{picked::Pick, *};

fn list(all: &Arc<Vec<model::Game>>, found: Vec<Found>, picks: Vec<Pick>, moves: Vec<(GameId, GameId)>, paths: &Paths) -> Library {
    rows::list(all, found, picks, moves, &mut Default::default(), paths)
}
use crate::storage::Paths;

/// An install from `origin` at `location`, of the records `matches` at their builds.
pub(crate) fn found(origin: Origin, location: &str, matches: &[(&Ref, Option<u32>)]) -> Found {
    let install = Install::new(origin, location.into());
    Found {
        install,
        matches: matches.iter().map(|(record, build)| Match { record: (*record).clone(), build: *build, app: None, via: None }).collect(),
    }
}

fn gog(records: &[(&Ref, Option<u32>)]) -> Found {
    found(Origin::Launcher(StoreId::parse("gog:1").unwrap()), "c:/games/echoes", records)
}

pub(super) fn record(id: &str, title: &str, store: &str, builds: Option<&[u32]>) -> model::Game {
    let id = Ref::parse(id).unwrap();
    let trainer = builds.map(|builds| Offer {
        id: id.clone(),
        engine: model::EngineId::new("e").unwrap(),
        cheats: 24,
        builds: Some(builds.to_vec()),
        revision: Some("r".into()),
        retired: false,
    });
    model::Game {
        id,
        title_id: title.into(),
        name: "Chained Echoes".into(),
        edition: None,
        terms: Vec::new(),
        store_ids: vec![StoreId::parse(store).unwrap()],
        exe: None,
        purchase: Vec::new(),
        standalone: Vec::new(),
        package_apps: Vec::new(),
        cover: None,
        thumbnail: None,
        maps: Vec::new(),
        trainer,
    }
}

pub(super) fn paths() -> Paths {
    Paths::new(env::temp_dir().join(format!("impulse-library-{}", process::id())))
}

fn temp_paths(tag: &str) -> Paths {
    let dir = env::temp_dir().join(format!("impulse-library-{tag}-{}", process::id()));
    let _ = fs::remove_dir_all(&dir);
    Paths::new(dir)
}

/// The `index`-th record, installed from GOG at `build`.
fn listed_at(catalog: Vec<model::Game>, index: usize, build: Option<u32>) -> Library {
    let install = gog(&[(&catalog[index].id, build)]);
    list(&Arc::new(catalog), vec![install], Vec::new(), Vec::new(), &paths())
}

/// The first record, installed from GOG at `build`.
fn listed(catalog: Vec<model::Game>, build: Option<u32>) -> Library {
    listed_at(catalog, 0, build)
}

fn catalog() -> Vec<model::Game> {
    // An Xbox release with the Steam release's trainer.
    let mut shared = record("wand:5", "t", "xbox:5", Some(&[5]));
    shared.trainer.as_mut().unwrap().id = Ref::parse("wand:2").unwrap();
    vec![
        record("wand:1", "t", "gog:1", None),
        record("wand:2", "t", "steam:2", Some(&[5])),
        record("wand:3", "other", "steam:3", Some(&[5])),
        record("wand:4", "t", "epic:4", None),
        shared,
    ]
}

/// The listed game's link.
/// Every game chose `to`, of the engine `e`.
fn link(to: &'static str) -> impl Fn(&Game) -> Chosen {
    move |_| Chosen { active: Some(engine()), engines: vec![(engine(), Ref::parse(to), Vec::new())], ..Chosen::default() }
}

fn engine() -> model::EngineId {
    model::EngineId::new("e").unwrap()
}

#[test]
fn a_game_without_a_trainer_offers_one_release_per_trainer_of_its_title() {
    let list = listed(catalog(), Some(7));
    let game = &list.games[0];
    assert!(game.support == Support::NoTrainer && game.offer().is_none());
    let others: Vec<_> = game.others().map(|other| (other.record.id.to_string(), &*other.store)).collect();
    assert_eq!(others, [("wand:2".to_owned(), "STEAM")]);
}

#[test]
fn a_title_is_its_sources_own() {
    let mut all = catalog();
    all.push(record("plugin-x:1", "t", "steam:8", Some(&[5])));
    let others: Vec<_> = listed(all, Some(7)).games[0].others().map(|other| other.record.id.to_string()).collect();
    assert_eq!(others, ["wand:2"], "another source's title of the same id is not this one");
}

#[test]
fn a_link_lends_another_records_trainer_and_the_game_keeps_its_own_install() {
    let mut list = listed(catalog(), Some(7));
    list.relink(link("wand:2"), &[], &[engine()]);
    let game = &list.games[0];
    assert_eq!(game.offer().map(|offer| offer.id.to_string()).as_deref(), Some("wand:2"));
    assert_eq!((game.id.as_str(), game.store.as_deref(), game.mods), (r"store:gog:1@c:\games\echoes", Some("GOG"), 24));
    assert!(game.support == Support::Unverified, "another store's build is not an update");
    assert_eq!(game.stamp.trainer.as_ref().map(Ref::to_string).as_deref(), Some("wand:2"));

    let mut fits = listed(catalog(), Some(5));
    fits.relink(link("wand:2"), &[], &[engine()]);
    assert!(fits.games[0].support == Support::Ready);
    fits.relink(|_| Chosen::default(), &[], &[engine()]);
    assert!(fits.games[0].support == Support::NoTrainer && fits.games[0].trainer_from().is_none());
}

#[test]
fn a_link_to_a_record_gone_without_a_trainer_or_its_own_means_its_own() {
    let mut all = catalog();
    all.push(record("wand:6", "t", "epic:6", Some(&[8])));
    for to in ["wand:9", "wand:4", "wand:2"] {
        let mut list = listed_at(all.clone(), 1, Some(5));
        list.relink(link("wand:6"), &[], &[engine()]);
        assert_eq!(list.games[0].offer().map(|o| o.id.to_string()).as_deref(), Some("wand:6"));
        list.relink(link(to), &[], &[engine()]);
        let game = &list.games[0];
        assert!(game.trainer_from().is_none(), "{to}");
        assert!(game.support == Support::Ready, "{to}");
        assert_eq!(game.offer().map(|o| o.id.to_string()).as_deref(), Some("wand:2"), "{to}");
    }
}

#[test]
fn another_record_of_the_same_trainer_is_its_link_but_no_new_copy() {
    let mut list = listed(catalog(), Some(5));
    assert_eq!(list.relink(link("wand:2"), &[], &[engine()]).len(), 1);
    assert!(list.relink(link("wand:5"), &[], &[engine()]).is_empty(), "the same trainer");
    assert_eq!(list.games[0].trainer_link().map(Ref::to_string).as_deref(), Some("wand:5"));
}

#[test]
fn switching_between_empty_engine_tabs_still_changes_the_selection() {
    let mut list = listed(catalog(), Some(5));
    let on = [engine(), model::EngineId::new("a").unwrap(), model::EngineId::new("b").unwrap()];
    let pick = |at: usize| {
        let active = Some(on[at].clone());
        move |_: &Game| Chosen { active: active.clone(), ..Chosen::default() }
    };
    list.relink(pick(1), &[], &on);
    let empty = list.games[0].stamp.clone();
    assert_eq!(list.relink(pick(2), &[], &on).len(), 1);
    assert_eq!(list.games[0].stamp, empty);
    assert!(list.relink(pick(2), &[], &on).is_empty());
}

#[test]
fn a_link_to_an_import_uses_it_unchecked_and_follows_its_revision() {
    let import = |revision: &str| Imported {
        offer: Offer {
            id: Ref::parse("tables:a").unwrap(),
            engine: model::EngineId::new("e").unwrap(),
            cheats: 9,
            builds: None,
            revision: Some(revision.into()),
            retired: false,
        },
        name: "Echoes".into(),
        file: None,
        imported: None,
        code: None,
    };
    let mut list = listed(catalog(), Some(7));
    list.relink(link("tables:a"), &[], &[engine()]);
    assert!(list.games[0].trainer_from().is_none(), "not imported (yet): its own");
    list.relink(link("tables:a"), &[import("1")], &[engine()]);
    let game = &list.games[0];
    assert!(game.support == Support::NotChecked && game.mods == 9);
    assert_eq!(game.trainer_link().map(Ref::to_string).as_deref(), Some("tables:a"));
    list.relink(link("tables:a"), &[import("2")], &[engine()]);
    assert_eq!(list.games[0].stamp.revision.as_deref(), Some("2"));
}

#[test]
fn the_engine_in_use_shows_its_own_trainer_or_none_and_one_turned_off_gives_way_to_the_games_own() {
    let ce = model::EngineId::new("ce").unwrap();
    let table = Imported {
        offer: Offer { id: Ref::parse("tables:a").unwrap(), engine: ce.clone(), cheats: 9, builds: None, revision: None, retired: false },
        name: "Echoes".into(),
        file: None,
        imported: None,
        code: None,
    };
    let chosen = |kept: Vec<Ref>| {
        let ce = ce.clone();
        move |_: &Game| Chosen { active: Some(ce.clone()), engines: vec![(ce.clone(), None, kept.clone())], ..Chosen::default() }
    };
    let mut list = listed_at(catalog(), 1, Some(5));
    list.relink(chosen(vec![Ref::parse("tables:a").unwrap()]), std::slice::from_ref(&table), &[engine(), ce.clone()]);
    let game = &list.games[0];
    assert!(game.offer().is_none() && game.support == Support::NoTrainer, "none in use there, never the own engine's");
    assert!(game.any_trainer() && game.trainer_link().is_none());
    assert_eq!(
        game.tabs.iter().map(|tab| (tab.engine.as_str(), tab.current.is_some(), tab.kept.len())).collect::<Vec<_>>(),
        [("ce", false, 1), ("e", true, 0)]
    );
    assert_eq!(list.keeping(&table.offer.id).count(), 1);

    list.relink(link("tables:a"), std::slice::from_ref(&table), &[engine(), ce.clone()]);
    assert_eq!(list.games[0].offer().unwrap().engine, engine(), "a stale link cannot change an offer's engine");

    list.relink(chosen(Vec::new()), &[], &[engine()]);
    let game = &list.games[0];
    assert_eq!((game.engine.as_ref().map(|e| e.as_str()), game.offer().map(|o| o.id.to_string())), (Some("e"), Some("wand:2".into())));

    // Its own engine off and nothing chosen: the first on, with nothing in use.
    list.relink(|_: &Game| Chosen::default(), &[], std::slice::from_ref(&ce));
    let game = &list.games[0];
    assert_eq!((game.engine.as_ref().map(|e| e.as_str()), game.offer().is_none()), (Some("ce"), true));
}

#[test]
fn a_record_another_launcher_recorded_at_the_folder_shows_and_starts_through_that_one() {
    let mut all = catalog();
    // An edition the scan left out for its same files: the row stands for it under the other launcher's id too.
    let renamed = model::Game { name: "Echoes Renamed".into(), exe: Some("e.exe".into()), ..record("wand:9", "u", "gog:1", Some(&[5])) };
    all[0].exe = Some("e.exe".into());
    all.push(renamed);
    let mut epic = found(Origin::Launcher(StoreId::parse("epic:4").unwrap()), "c:/games/echoes", &[(&all[0].id, Some(7))]);
    epic.matches[0].via = StoreId::parse("gog:1");
    let list = list(&Arc::new(all), vec![epic], Vec::new(), Vec::new(), &paths());
    let game = &list.games[0];
    assert_eq!((game.id.as_str(), game.store.as_deref()), (r"store:epic:4@c:\games\echoes", Some("GOG")), "the row stays the folder's");
    assert_eq!(game.page.as_ref().map(|(launcher, _)| *launcher), Some("GOG Galaxy"));
    assert_eq!(game.target().unwrap().install.origin, Origin::Launcher(StoreId::parse("gog:1").unwrap()));
    assert_eq!(list.sources(game)[0].name, "GOG");
    let finds = list.finds();
    assert!(finds.iter().all(|find| find.name != "Echoes Renamed"), "not a game of its own");
    assert!(finds.iter().any(|find| find.row.as_ref() == Some(&game.id) && find.search.contains("echoes renamed")));
}

#[test]
fn a_catalog_game_has_no_install_and_its_trainer_is_unverified() {
    let mut all = catalog();
    all[0].purchase = vec!["https://www.gog.com/game/echoes".into()];
    all[1].purchase = vec!["steam://run/2".into(), "https://store.steampowered.com/app/2".into()];
    let wand = |id: &str| Ref::parse(id).unwrap();
    let game = browse(&all, &wand("wand:2"), GameId::record(&wand("wand:2")), &paths()).unwrap();
    assert!(!game.installed() && game.support == Support::Unverified && game.stamp.build.is_none() && game.page.is_none());
    assert_eq!((game.id.as_str(), game.store.as_deref(), game.mods), ("wand:2", Some("STEAM"), 24));
    let stores: Vec<_> = game.stores.iter().map(|(store, link)| (store.name, link.as_str())).collect();
    assert_eq!(stores, [("STEAM", "https://store.steampowered.com/app/2"), ("GOG", "https://www.gog.com/game/echoes")]);
    assert!(browse(&catalog(), &wand("wand:9"), GameId::record(&wand("wand:9")), &paths()).is_none());

    // Multi-store URIs in one record and a mismatched record store label both follow destination store.
    let mut single = record("wand:2", "single", "steam:2", Some(&[5]));
    single.purchase = vec!["https://www.gog.com/game/echoes".into(), "https://store.steampowered.com/app/2".into()];
    let browsed = browse(&[single], &wand("wand:2"), GameId::record(&wand("wand:2")), &paths()).unwrap();
    let stores: Vec<_> = browsed.stores.iter().map(|(store, link)| (store.name, link.as_str())).collect();
    assert_eq!(stores, [("STEAM", "https://store.steampowered.com/app/2"), ("GOG", "https://www.gog.com/game/echoes")]);
}

#[test]
fn the_search_holds_the_listed_games_and_a_record_per_other_title_with_a_trainer_steams_first() {
    let mut all = catalog();
    all[0].exe = Some("echoes.exe".into());
    all.extend([record("wand:6", "x", "epic:6", Some(&[1])), record("wand:7", "x", "steam:7", Some(&[1]))]);
    // Another title's record of the listed install, with its files: the listed game stands for that title.
    let edition =
        model::Game { name: "Chained Echoes: Deluxe".into(), ..with_exe(record("wand:8", "dx", "gog:1", Some(&[1])), "Echoes.exe") };
    all.extend([edition, record("wand:9", "dx", "steam:9", Some(&[1]))]);
    // A collection's other game shares the store id, not the files.
    all.push(with_exe(record("wand:10", "pack", "gog:1", Some(&[1])), "other.exe"));
    let list = listed(all, None);
    let finds: Vec<_> = list.finds().iter().map(|find| (list.catalog[find.at.unwrap()].id.to_string(), find.row.is_some())).collect();
    let row = |id: &str, listed| (id.to_owned(), listed);
    assert_eq!(finds, [row("wand:1", true), row("wand:3", false), row("wand:7", false), row("wand:10", false)]);
    assert_eq!(searched(&list.finds(), "deluxe"), [0], "the edition's name finds the install standing for it");
}

#[test]
fn library_mutations_keep_picked_and_list_in_sync() {
    let paths = temp_paths("sync");
    let all = Arc::new(catalog());
    let launcher = gog(&[(&all[0].id, Some(1))]);
    let gog = GameId::of(&launcher.install);
    let (picked_exe, picked_only_exe) = (PathBuf::from(r"C:\custom\echoes.exe"), PathBuf::from(r"C:\custom\steam.exe"));
    let steam = GameId::exe(&picked_only_exe);
    let mut picked = Picked::load(&paths);
    picked.set(&steam, picked_only_exe.clone(), Some(&all[1].id));
    let alone = found(Origin::Picked(picked_only_exe), "c:/custom", &[(&all[1].id, None)]);
    let mut lib =
        list(&all, vec![launcher], vec![Pick { key: steam.clone(), record: None, found: Some(alone), used: true }], Vec::new(), &paths);
    lib.pick(&gog, found(Origin::Picked(picked_exe), "c:/custom", &[(&all[0].id, None)]), &mut picked, &mut Selections::load(&paths));
    assert_eq!(picked.snapshot().used(&gog), Some(true));
    assert!(lib.switch(&gog, &mut picked));
    assert_eq!(picked.snapshot().used(&gog), Some(false));
    assert!(matches!(lib.forget(&gog, &mut picked), Forgotten::Switched));
    assert_eq!(picked.snapshot().used(&gog), None);
    let Forgotten::Removed(without) = lib.forget(&steam, &mut picked) else { panic!("expected removal") };
    assert_eq!(picked.snapshot().used(&steam), None);
    assert_eq!(without.games.len(), 1);
    assert_eq!(without.row_of(&all[0].id), Some(&gog));
    let _ = fs::remove_dir_all(paths.installs().parent().unwrap());
}

#[test]
fn a_pick_kept_by_its_record_goes_to_that_records_launcher_row_else_to_a_row_of_its_own() {
    let all = Arc::new(catalog());
    let launcher = gog(&[(&all[0].id, Some(1))]);
    let row = GameId::of(&launcher.install);
    let exe = |name: &str| PathBuf::from(format!(r"C:\picked\{name}.exe"));
    let pick = |key: GameId, name: &str, record: &Ref| Pick {
        record: Some(record.clone()),
        key,
        found: Some(found(Origin::Picked(exe(name)), r"C:\picked", &[(record, None)])),
        used: true,
    };
    let older = |at: usize| GameId::record(&all[at].id);
    let list_of = |picks| list(&all, vec![launcher.clone()], picks, Vec::new(), &paths());

    let moved = list_of(vec![pick(older(0), "a", &all[0].id), pick(older(1), "b", &all[1].id)]);
    assert_eq!(moved.moved_to(&older(0)), Some(&row));
    assert_eq!(moved.moved_to(&older(1)), Some(&GameId::exe(&exe("b"))));
    let game = moved.games.iter().find(|game| game.id == row).unwrap();
    assert!(game.location() == Some(Path::new(r"C:\picked")) && game.other.is_some(), "attached, used");

    // The row's own pick stays, its file there or not: the older one is a row apart.
    let both = list_of(vec![pick(older(0), "a", &all[0].id), pick(row.clone(), "c", &all[0].id)]);
    let missing = Pick { found: None, ..pick(older(0), "a", &all[0].id) };
    let deferred = list_of(vec![missing, pick(row.clone(), "c", &all[0].id)]);
    assert_eq!(deferred.moved_to(&older(0)), None);
    assert_eq!(both.moved_to(&older(0)), Some(&GameId::exe(&exe("a"))));
    assert_eq!(both.games.len(), 2);
    let gone = Pick { found: None, ..pick(row.clone(), "c", &all[0].id) };
    let reserved = list_of(vec![pick(older(0), "a", &all[0].id), gone]);
    assert_eq!(reserved.moved_to(&older(0)), Some(&GameId::exe(&exe("a"))));

    // Nor does it take a row's key that a pick whose file is gone holds.
    let held = Pick { found: None, ..pick(GameId::exe(&exe("b")), "b", &all[1].id) };
    let reserved = list_of(vec![held, pick(older(1), "b", &all[1].id)]);
    assert!(reserved.picks_moved.is_empty() && reserved.games.len() == 1);

    // One whose record left the catalog is a row with none, where the record's state follows it.
    let gone = Ref::parse("wand:99").unwrap();
    let left =
        list_of(vec![Pick { found: Some(found(Origin::Picked(exe("d")), r"C:\picked", &[])), ..pick(GameId::record(&gone), "d", &gone) }]);
    let to = GameId::exe(&exe("d"));
    assert!(left.row_of(&gone) == Some(&to) && left.games.iter().any(|game| game.id == to && game.record.is_none()));

    // Without a catalog nothing moves: an older key stays a row of its own, the launcher's install one with no record.
    let none = list(&Arc::new(Vec::new()), vec![launcher.clone()], vec![pick(older(0), "a", &all[0].id)], Vec::new(), &paths());
    assert!(none.picks_moved.is_empty() && none.games.len() == 2 && none.games.iter().all(|game| game.record.is_none()));
    assert!(none.games.iter().any(|game| game.id == older(0)));

    let collection = gog(&[(&all[2].id, Some(5)), (&all[0].id, Some(1))]);
    let own = GameId::exe(&exe("x"));
    let placed =
        list(&all, vec![collection], vec![pick(own.clone(), "x", &all[0].id), pick(older(0), "a", &all[0].id)], Vec::new(), &paths());
    let member = row.member(title(&all[0]));
    assert_eq!(placed.moved_to(&older(0)), Some(&member));
    assert!(placed.games.iter().any(|game| game.id == own));
    let game = placed.games.iter().find(|game| game.id == member).unwrap();
    assert!(game.install_in_use().unwrap().origin.is_picked());
    assert_eq!(game.other.as_ref().unwrap().matches[0].record, all[0].id);
}

#[test]
fn an_install_gone_from_its_folder_moved_to_the_one_new_install_of_its_app() {
    let paths = temp_paths("moved");
    let all = Arc::new(catalog());
    let at = |location: &Path| found(Origin::Launcher(StoreId::parse("gog:1").unwrap()), &location.to_string_lossy(), &[]);
    let dir = paths.installs().parent().unwrap().to_path_buf();
    let (here, gone, new, copy) = (dir.join("here"), dir.join("gone"), dir.join("new"), dir.join("copy"));
    for folder in [&here, &new, &copy] {
        fs::create_dir_all(folder).unwrap();
    }
    let unplugged = ('D'..='Z').map(|drive| PathBuf::from(format!(r"{drive}:\"))).find(|root| !root.exists()).unwrap().join("game");
    let id = |location: &Path| GameId::of(&at(location).install);

    let moved = |paths: &Paths, now: &[Found]| installs::moved(&installs::kept(paths).unwrap().0, now);
    installs::keep(&paths, &[at(&gone)], &Default::default());
    assert_eq!(moved(&paths, &[at(&new)]), [(id(&gone), id(&new))]);
    assert!(moved(&paths, &[at(&new), at(&copy)]).is_empty(), "two new installs: neither");
    assert!(moved(&paths, &[at(&dir.join("listed only"))]).is_empty(), "a new install its folder is not");
    installs::keep(&paths, &[at(&here)], &Default::default());
    assert!(moved(&paths, &[at(&new)]).is_empty(), "its folder is still there: a second copy");
    installs::keep(&paths, &[at(&unplugged)], &Default::default());
    assert!(moved(&paths, &[at(&new)]).is_empty(), "its drive is not there");

    // Its pick goes along, and the state its id kept.
    let exe = new.join("mod.exe");
    let pick = Pick { record: None, key: id(&gone), found: Some(found(Origin::Picked(exe), &new.to_string_lossy(), &[])), used: true };
    let moved = list(&all, vec![at(&new)], vec![pick], vec![(id(&gone), id(&new))], &paths);
    assert_eq!(moved.moved_to(&id(&gone)), Some(&id(&new)));
    assert_eq!(moved.picks_moved[&id(&gone)].row, Some(id(&new)));
    assert_eq!(moved.games.len(), 1);
    let _ = fs::remove_dir_all(dir);
}

#[test]
fn a_kept_install_shows_by_its_first_record_still_in_the_catalog() {
    let all = Arc::new(catalog());
    let gone = Ref::parse("wand:99").unwrap();
    let list = list(&all, vec![gog(&[(&gone, None), (&all[3].id, None)])], Vec::new(), Vec::new(), &paths());
    assert_eq!(list.games[0].record_id(), Some(&all[3].id));
}

#[test]
fn an_install_no_record_names_is_a_game_by_its_launchers_name_but_a_tool_is_not_listed() {
    let steam = |id: &str, label: &str, kind| {
        let origin = Origin::Launcher(StoreId::parse(id).unwrap());
        let mut found = found(origin, &format!(r"C:\Steam\{label}"), &[]);
        (found.install.label, found.install.kind) = (Some(label.into()), kind);
        found
    };
    let installs = vec![steam("steam:9", "Unnamed Game", AppKind::Game), steam("steam:10", "Redist", AppKind::Extra)];
    let list = list(&Arc::new(catalog()), installs, Vec::new(), Vec::new(), &paths());
    let shown: Vec<_> = list.games.iter().map(|game| (game.name.as_ref(), game.record_id())).collect();
    assert_eq!(shown, [("Unnamed Game", None)]);
    assert!(list.games[0].support == Support::NoTrainer);
    assert_eq!(list.games[0].hero, Some(model::Image::Url(launchers::steam_hero(9))), "Steam's art by the app's own id");
    let finds = list.finds();
    let unnamed = &finds[searched(&finds, "unnamed")[0]];
    let found = (unnamed.row.as_ref(), unnamed.at, unnamed.name.as_str(), unnamed.store.as_str());
    assert_eq!(found, (Some(&list.games[0].id), None, "Unnamed Game", "STEAM"), "found by its row, as its launcher names it");
}

#[test]
fn the_scan_makes_the_square_of_each_install_it_lists_a_tool_a_record_names_included() {
    let cache = env::temp_dir().join(format!("impulse-rows-squares-{}", process::id()));
    fs::create_dir_all(&cache).unwrap();
    let all = catalog();
    let tool = |name: &str, matches: &[(&Ref, Option<u32>)]| {
        let icon = cache.join(format!("{name}.png"));
        image::RgbaImage::new(8, 8).save_with_format(&icon, image::ImageFormat::Png).unwrap();
        let mut found = found(Origin::Launcher(StoreId::parse("gog:1").unwrap()), r"C:\GOG\Tool", matches);
        (found.install.kind, found.install.art.icon) = (AppKind::Extra, Some(model::Image::File(icon)));
        found
    };
    let (named, unnamed) = (tool("named", &[(&all[3].id, None)]), tool("unnamed", &[]));
    super::rows::squares(&[named.clone(), unnamed.clone()], &[], &cache);
    let square = |found: &Found| crate::media::thumbnail(&cache, &found.install.art, crate::media::Squares::Reuse);
    assert!(square(&named).is_some());
    assert_eq!(square(&unnamed), None, "not listed, not made");
    let _ = fs::remove_dir_all(cache);
}

/// Needs installed games with local artwork. Uses a fresh thumbnail cache and no catalog.
#[test]
#[ignore]
fn installed_previews_without_a_catalog() {
    let paths = temp_paths("local-previews");
    let (library, _) = scan(&Arc::default(), &Picked::load(&paths).snapshot(), &paths);
    let games = library.games();
    let local = games.iter().filter(|game| matches!(&game.thumbnail, Some(Image::File(file)) if file.is_file())).count();
    let available = games.iter().filter(|game| game.thumbnail.is_some()).count();
    println!("{} games, {local} local previews, {available} with a thumbnail source", games.len());
    assert!(local > 0);
    fs::remove_dir_all(paths.root()).unwrap();
}

fn searched(finds: &[Find], query: &str) -> Vec<usize> {
    crate::search::rank(finds, query, |find| (&find.search, "", u8::from(find.row.is_none())))
}

fn with_exe(mut record: model::Game, exe: &str) -> model::Game {
    record.exe = Some(exe.into());
    record
}
