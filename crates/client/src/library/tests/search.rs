use super::*;

fn edition(name: &str, store: &str) -> model::Game {
    model::Game { name: name.into(), exe: Some("game.exe".into()), ..record(&format!("s:{name}"), name, store, Some(&[1])) }
}

#[test]
fn the_launchers_edition_name_finds_the_installed_row_without_changing_its_sort_or_record() {
    let mut game = edition("Mafia III", "epic:game");
    game.terms.push("Mafia 3".into());
    let mut install = found(Origin::Launcher(game.store_ids[0].clone()), "c:/games/mafia", &[(&game.id, None)]);
    install.install.label = Some("Mafia III: Definitive Edition".into());
    let all = Arc::new(vec![game]);
    let library = list(&all, vec![install], vec![], vec![], &paths());
    let row = &library.games[0];
    assert!(row.search.contains("definitive edition"));
    assert_eq!(by_name(&row.search, "mafia iii"), std::cmp::Ordering::Equal);
    let finds = library.finds();
    assert_eq!(searched(&finds, "Mafia III: Definitive Edition"), [0]);
    assert_eq!(searched(&finds, "Mafia 3"), [0]);
    assert_eq!(finds[0].row.as_ref(), Some(&row.id));
    assert_eq!(row.record_id(), Some(&all[0].id));
}

#[test]
fn a_pick_keeps_the_launchers_aliases_once_each_in_catalog_order() {
    let mut base = edition("Base", "gog:1");
    base.exe = Some("GAME.exe".into());
    let via = edition("Via", "epic:ns:app");
    let mut both = edition("Both", "gog:1");
    both.store_ids.push(StoreId::parse("epic:ns:app").unwrap());
    let all = Arc::new(vec![base, via, both, edition("Alias", "UWP:family")]);
    let mut install = gog(&[(&all[0].id, None)]);
    install.matches[0].via = StoreId::parse("EPIC:NS:App");
    install.install.aliases = vec![StoreId::parse("uwp:FAMILY").unwrap(), StoreId::parse("gog:1").unwrap()];
    let exe = found(Origin::Picked("c:/custom/game.exe".into()), "c:/custom", &[(&all[0].id, None)]);
    let pick = Pick { key: GameId::of(&install.install), record: None, found: Some(exe), used: true };
    let games = list(&all, vec![install], vec![pick], vec![], &paths());
    let finds = games.finds();
    assert_eq!(finds.len(), 1);
    assert_eq!(finds[0].search, "base\nvia\nboth\nalias");
}

#[test]
fn equal_title_ids_from_different_sources_do_not_share_an_edition() {
    let base = edition("Base", "gog:1");
    let other = model::Game { id: Ref::parse("other:1").unwrap(), ..base.clone() };
    let all = Arc::new(vec![base, other, edition("Deluxe", "gog:1")]);
    let install = gog(&[(&all[0].id, None), (&all[1].id, None)]);
    let finds = list(&all, vec![install], vec![], vec![], &paths()).finds();
    assert_eq!(finds.len(), 3);
    assert_eq!(searched(&finds, "deluxe"), [2]);
    assert_eq!(finds[2].row, None);
}

#[test]
fn a_lone_pick_hides_its_title_and_takes_precedence_over_a_store_match() {
    let picked = edition("Picked", "steam:3");
    let sibling = model::Game { title_id: picked.title_id.clone(), ..edition("Sibling", "steam:4") };
    let all = Arc::new(vec![edition("Base", "gog:1"), picked, sibling, edition("Held", "gog:1")]);
    let exe = found(Origin::Picked("c:/custom/game.exe".into()), "c:/custom", &[(&all[1].id, None), (&all[3].id, None)]);
    let pick = Pick { key: GameId::of(&exe.install), record: None, found: Some(exe), used: true };
    let games = list(&all, vec![gog(&[(&all[0].id, None)])], vec![pick], vec![], &paths());
    let finds = games.finds();
    assert_eq!(finds.len(), 2);
    assert_eq!(finds[0].search, "base");
    assert_eq!(finds[1].search, "picked\nheld");
}

#[test]
fn the_trainer_picker_lists_records_with_a_trainer_its_titles_then_its_installs_records_first() {
    let list = listed(catalog(), None);
    assert_eq!(list.trainer_records(&list.games[0]), [1, 4, 2]);
    let mut all = catalog();
    all[0].exe = Some("echoes.exe".into());
    all.push(with_exe(record("wand:8", "dx", "gog:1", Some(&[1])), "echoes.exe"));
    let list = listed(all, None);
    assert_eq!(list.trainer_records(&list.games[0]), [1, 4, 5, 2]);
    // Installed from Xbox, that release's own comes before Steam's.
    let list = listed_at(catalog(), 4, None);
    assert_eq!(list.trainer_records(&list.games[0]), [4, 1, 2]);
}

#[test]
fn another_stores_trainer_stands_out_only_over_a_live_own_one() {
    let misses = |all: Vec<model::Game>, installed: &[usize], picked: bool, to: &'static str| {
        let matches: Vec<_> = installed.iter().map(|&at| (&all[at].id, Some(5))).collect();
        let origin = if picked { Origin::Picked("c:/g/g.exe".into()) } else { Origin::Launcher(StoreId::parse("gog:1").unwrap()) };
        let install = found(origin, "c:/g", &matches);
        let mut game = rows::game(GameId::of(&install.install), Some(all[installed[0]].clone()), Some(install), None, Path::new("."));
        let chosen = link(to)(&game);
        let choices = choice::lookup(&all, &[], chosen.engines.iter().filter_map(|(_, current, _)| current.as_ref()));
        (game.engine, game.tabs) = choice::resolve(&game, chosen, &[engine()], &choices);
        assert_eq!(game.trainer_from().is_some(), to != "wand:2" || installed[0] != 1, "{to}");
        game.misses_own_trainer()
    };
    assert!(misses(catalog(), &[1], false, "wand:3"), "its own is there");
    assert!(!misses(catalog(), &[1], false, "wand:2"), "its own in use");
    assert!(!misses(catalog(), &[0], false, "wand:2"), "it has none of its own");
    assert!(!misses(catalog(), &[1], false, "wand:5"), "the same trainer on another record");
    assert!(!misses(catalog(), &[1, 2], false, "wand:3"), "the install is that record's too");
    assert!(!misses(catalog(), &[1], true, "wand:3"), "the user's executable may be that store's");
    let mut retired = catalog();
    retired[1].trainer.as_mut().unwrap().retired = true;
    assert!(!misses(retired, &[1], false, "wand:3"), "its own is given up");
}
