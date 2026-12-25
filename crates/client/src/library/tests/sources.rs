//! Where a game may run from: every launcher's install of its title and the user's own executable.

use super::*;
use crate::library::sources::Source;

fn installed(store: &str, folder: &str, label: &str, record: Option<&Ref>) -> Found {
    let origin = Origin::Launcher(StoreId::parse(store).unwrap());
    let mut found = found(origin, folder, &record.map(|record| (record, Some(5))).into_iter().collect::<Vec<_>>());
    found.install.label = Some(label.into());
    found
}

fn names(list: &Library, game: &Game) -> Vec<(String, bool)> {
    list.sources(game).into_iter().map(|row| (row.name, row.current)).collect()
}

#[test]
fn a_titles_installs_are_each_others_sources_in_one_order_and_open_their_own_rows() {
    let mut all = catalog();
    all[1].edition = Some("Deluxe".into());
    all[1].exe = Some("data.dll".into());
    all[2].name = "Another".into();
    let founds = vec![
        installed("gog:1", "c:/gog", "Chained Echoes", Some(&all[0].id)),
        installed("steam:2", "c:/steam", "Chained Echoes", Some(&all[1].id)),
        installed("steam:3", "c:/other", "Another", Some(&all[2].id)),
    ];
    let list = list(&Arc::new(all), founds, Vec::new(), Vec::new(), &paths());
    let row = |store: &str| list.games().iter().find(|game| game.store.as_deref() == Some(store) && game.name.as_ref() == "Chained Echoes");
    let (gog, steam) = (row("GOG").unwrap(), row("STEAM").unwrap());
    let sources = list.sources(gog);
    let at = |name: &str| sources.iter().find(|row| row.name == name).unwrap();
    assert_eq!(sources.len(), 2);
    assert_eq!((&at("GOG").game, at("GOG").current), (&gog.id, true));
    let other = Source {
        game: steam.id.clone(),
        other: false,
        edition: None,
        name: "STEAM Deluxe".into(),
        icon: Some("stores/steam.svg"),
        own: false,
        current: false,
        folder: steam.location().unwrap().into(),
        exes: Vec::new(),
    };
    assert_eq!(at("STEAM Deluxe"), &other, "a version file that is no program is not shown as one");
    let turned: Vec<_> = names(&list, steam).into_iter().map(|(name, current)| (name, !current)).collect();
    assert_eq!(turned, names(&list, gog), "the same rows on both pages");
}

#[test]
fn games_no_catalog_knows_are_one_title_by_name_whatever_the_launcher() {
    let founds = vec![
        installed("origin:x", "c:/ea", "Lone Game", None),
        installed("amazon:y", "c:/amazon", "LONE GAME", None),
        installed("epic:z", "c:/epic", "Lone Game 2", None),
    ];
    let list = list(&Arc::new(Vec::new()), founds, Vec::new(), Vec::new(), &paths());
    let ea = list.games().iter().find(|game| game.store.as_deref() == Some("EA")).unwrap();
    let mut sources: Vec<_> = list.sources(ea).into_iter().map(|row| (row.name, row.icon)).collect();
    sources.sort();
    assert_eq!(sources, [("AMAZON".into(), None), ("EA".into(), Some("stores/origin.svg"))]);
}

#[test]
fn the_users_own_executable_comes_last_whichever_is_in_use() {
    let all = Arc::new(catalog());
    let mut list = listed(catalog(), None);
    let id = list.games()[0].id.clone();
    let paths = temp_paths("own-source");
    let (mut picks, mut selections) = (Picked::load(&paths), Selections::load(&paths));
    let own = Found {
        install: Install::new(Origin::Picked(r"D:\copy\echoes.exe".into()), r"D:\copy".into()),
        ..installed("gog:1", "", "", Some(&all[0].id))
    };
    list.pick(&id, own, &mut picks, &mut selections);
    let rows = |used: bool| [("GOG".to_owned(), !used), ("echoes.exe".to_owned(), used)];
    assert_eq!(names(&list, &list.games()[0]), rows(true));
    let last = list.sources(&list.games()[0]).pop().unwrap();
    assert_eq!((last.own, last.icon, last.exes), (true, None, vec![r"D:\copy\echoes.exe".into()]));
    list.switch(&id, &mut picks);
    assert_eq!(names(&list, &list.games()[0]), rows(false));
    let _ = fs::remove_dir_all(paths.installs().parent().unwrap());
}

#[test]
fn another_launchers_row_names_its_own_install_while_the_users_executable_runs_there() {
    let mut all = catalog();
    (all[0].edition, all[0].exe) = (Some("Old".into()), Some("old.exe".into()));
    (all[1].edition, all[1].exe) = (Some("New".into()), Some("new.exe".into()));
    let all = Arc::new(all);
    let founds = vec![installed("gog:1", "c:/gog", "Echoes", Some(&all[0].id)), installed("epic:4", "c:/epic", "Echoes", Some(&all[3].id))];
    let mut list = list(&all, founds, Vec::new(), Vec::new(), &paths());
    let [gog, epic] =
        ["GOG", "EPIC"].map(|store| list.games().iter().find(|game| game.store.as_deref() == Some(store)).unwrap().id.clone());
    let paths = temp_paths("sibling-source");
    let own = Found {
        install: Install::new(Origin::Picked(r"D:\copy\new.exe".into()), r"D:\copy".into()),
        ..installed("steam:2", "", "", Some(&all[1].id))
    };
    list.pick(&gog, own, &mut Picked::load(&paths), &mut Selections::load(&paths));
    let rows = list.sources(list.game(&epic).unwrap());
    let row = rows.iter().find(|row| row.game == gog).unwrap();
    assert_eq!((row.name.as_str(), row.other, row.current, row.own), ("GOG Old", true, false, false), "picking it uses the launcher's");
    assert_eq!(rows.len(), 2, "the executable is a source of its own game only");
    let _ = fs::remove_dir_all(paths.installs().parent().unwrap());
}

#[test]
fn another_launchers_row_per_edition_and_one_found_by_the_records_store_id() {
    let mut all = catalog();
    (all[1].edition, all[1].exe) = (Some("One".into()), Some("one.exe".into()));
    all.push(model::Game { edition: Some("Two".into()), exe: Some("two.exe".into()), ..record("wand:6", "t", "steam:2", Some(&[5])) });
    all[0].store_ids.push(StoreId::parse("origin:x").unwrap());
    let mut steam = installed("steam:2", "c:/steam", "Echoes", Some(&all[1].id));
    steam.matches.push(Match { record: all[5].id.clone(), build: Some(5), app: None, via: None });
    let founds = vec![
        installed("gog:1", "c:/gog", "Echoes", Some(&all[0].id)),
        steam,
        installed("origin:x", "c:/ea", "Chained Echoes Deluxe", None),
    ];
    let list = list(&Arc::new(all), founds, Vec::new(), Vec::new(), &paths());
    let gog = list.games().iter().find(|game| game.store.as_deref() == Some("GOG")).unwrap();
    let mut names: Vec<_> = list.sources(gog).into_iter().map(|row| (row.name, row.edition)).collect();
    names.sort();
    let row = |name: &str, edition: Option<&str>| (name.to_owned(), edition.map(str::to_owned));
    assert_eq!(names, [row("EA", None), row("GOG", None), row("STEAM One", Some("one.exe")), row("STEAM Two", Some("two.exe"))]);
}
