//! Stores as the app shows them, and a game's page to open in one the user does not have it from.

use model::StoreId;

use crate::{
    ea, epic, gog,
    registry::{self, CLASSES_ROOT, View},
    rockstar, steam, ubisoft, xbox,
};

/// A store as the app shows it; a launcher's module declares its own (`STORE`).
#[derive(Debug, PartialEq)]
pub struct Store {
    /// What its ids start with.
    pub(crate) prefix: &'static str,
    pub name: &'static str,
    /// Its mark's asset path (`store_icon`).
    pub icon: &'static str,
    pub(crate) mark: &'static [u8],
}

/// Marks are Simple Icons' (CC0); GOG's is its letter alone, as the whole one blurs in a menu row.
macro_rules! store {
    ($prefix:literal, $name:literal) => {
        $crate::store::Store {
            prefix: $prefix,
            name: $name,
            icon: concat!("stores/", $prefix, ".svg"),
            mark: include_bytes!(concat!(env!("CARGO_MANIFEST_DIR"), "/assets/", $prefix, ".svg")),
        }
    };
}
pub(crate) use store;

const ITCH: Store = store!("itch", "ITCH");
const BATTLENET: Store = store!("battlenet", "BATTLENET");

/// In the order they are listed.
static STORES: [&Store; 9] =
    [&steam::STORE, &epic::STORE, &gog::STORE, &xbox::STORE, &ubisoft::STORE, &ea::STORE, &rockstar::STORE, &BATTLENET, &ITCH];

/// The store apps' page routes; any other app link is refused: the links come from a remote catalog.
const APP_PAGES: [(&str, &Store); 5] = [
    ("steam://store/", &steam::STORE),
    ("com.epicgames.launcher://store/", &epic::STORE),
    (gog::PAGE, &gog::STORE),
    (xbox::PAGE, &xbox::STORE),
    ("msxbox://game/", &xbox::STORE),
];

/// The stores' web hosts: a page elsewhere would show under a store's name.
const WEB_STORES: [(&str, &Store); 13] = [
    ("store.steampowered.com", &steam::STORE),
    ("www.epicgames.com", &epic::STORE),
    ("store.epicgames.com", &epic::STORE),
    ("www.gog.com", &gog::STORE),
    ("www.microsoft.com", &xbox::STORE),
    ("apps.microsoft.com", &xbox::STORE),
    ("www.xbox.com", &xbox::STORE),
    ("store.ubi.com", &ubisoft::STORE),
    ("store.ubisoft.com", &ubisoft::STORE),
    ("www.origin.com", &ea::STORE),
    ("www.ea.com", &ea::STORE),
    ("store.rockstargames.com", &rockstar::STORE),
    ("shop.battle.net", &BATTLENET),
];

impl Store {
    /// The one whose ids start with `prefix`, when we know it.
    pub fn of(prefix: &str) -> Option<&'static Self> {
        STORES.into_iter().find(|store| store.prefix.eq_ignore_ascii_case(prefix))
    }
}

/// A store id's prefix as the app prints it.
pub fn store_name(prefix: &str) -> String {
    Store::of(prefix).map_or_else(|| prefix.to_uppercase(), |store| store.name.into())
}

/// The mark behind a `Store::icon`.
pub fn store_icon(path: &str) -> Option<&'static [u8]> {
    STORES.iter().find(|store| store.icon == path).map(|store| store.mark)
}

/// The launcher's name and the URI of the game's page in it, for the stores that have one.
pub fn page(store_id: &StoreId) -> Option<(&'static str, String)> {
    let id = store_id.id();
    Some(match store_id.store() {
        "steam" => ("Steam", steam::page(store_id.steam_app()?)),
        "gog" => ("GOG Galaxy", gog::page(id)?),
        "uwp" => ("Microsoft Store", xbox::page(id)?),
        _ => return None,
    })
}

/// How well a link leads to the game, the best last.
#[derive(Clone, Copy, PartialEq, PartialOrd)]
enum Page {
    Search,
    Web,
    App,
}

/// One page of the game `name` per store of `uris`: its app's when Windows has the app (blocking: the registry), else
/// its web page.
pub fn store_links<'a>(name: &str, uris: impl IntoIterator<Item = &'a str>) -> Vec<(&'static Store, String)> {
    links(name, uris, handled)
}

fn classify(uri: &str, handled: &impl Fn(&str) -> bool) -> Option<(&'static Store, Page)> {
    // A quote or a space would reach the app's command line.
    if !uri.bytes().all(|b| b.is_ascii_graphic() && !br#""<>\^`{|}"#.contains(&b)) {
        return None;
    }
    if let Some((_, store)) = APP_PAGES.iter().find(|(page, _)| uri.starts_with(page)) {
        if uri.split_once("://").is_some_and(|(scheme, _)| handled(scheme)) {
            return Some((store, Page::App));
        }
        // The catalog has no web page of GOG's games.
        return uri.starts_with(gog::PAGE).then_some((store, Page::Search));
    }
    let rest = uri.strip_prefix("https://")?;
    let host = rest.split('/').next().unwrap_or_default();
    WEB_STORES.iter().find(|(known, _)| known.eq_ignore_ascii_case(host)).map(|(_, store)| (*store, Page::Web))
}

fn links<'a>(name: &str, uris: impl IntoIterator<Item = &'a str>, handled: impl Fn(&str) -> bool) -> Vec<(&'static Store, String)> {
    let mut best: [Option<(Page, &str)>; STORES.len()] = Default::default();
    for uri in uris {
        let Some((store, page)) = classify(uri, &handled) else { continue };
        let Some(at) = STORES.iter().position(|known| *known == store) else { continue };
        if best[at].as_ref().is_none_or(|(kept, _)| *kept < page) {
            best[at] = Some((page, uri));
        }
    }
    let link = |(page, uri): (Page, &str)| if page == Page::Search { gog::search(name) } else { uri.to_owned() };
    STORES.into_iter().zip(best).filter_map(|(store, best)| Some((store, link(best?)))).collect()
}

/// Windows opens links of `scheme` with an app.
fn handled(scheme: &str) -> bool {
    registry::open(CLASSES_ROOT, scheme, View::Wow64).is_some_and(|key| key.get_string("URL Protocol").is_ok())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn named(uris: &[&'static str], handled: impl Fn(&str) -> bool) -> Vec<(&'static str, String)> {
        links("Baldur's Gate 3", uris.iter().copied(), handled).into_iter().map(|(store, link)| (store.name, link)).collect()
    }

    fn link(store: &'static str, uri: &str) -> (&'static str, String) {
        (store, uri.to_owned())
    }

    #[test]
    fn the_store_app_opens_its_page_when_windows_has_it_else_the_web() {
        let steam = ["steam://store/1", "https://store.steampowered.com/app/1"];
        assert_eq!(named(&steam, |scheme| scheme == "steam"), [link("STEAM", "steam://store/1")]);
        assert_eq!(named(&steam, |_| false), [link("STEAM", "https://store.steampowered.com/app/1")]);
        assert_eq!(named(&["https://Store.SteamPowered.com/app/1"], |_| false), [link("STEAM", "https://Store.SteamPowered.com/app/1")]);
    }

    #[test]
    fn gog_without_galaxy_is_searched_by_name_unless_a_web_page_is_known() {
        let galaxy = "goggalaxy://openGameView/2";
        assert_eq!(named(&[galaxy], |_| true), [link("GOG", galaxy)]);
        assert_eq!(named(&[galaxy], |_| false), [link("GOG", "https://www.gog.com/en/games?query=Baldur%27s%20Gate%203")]);
        assert_eq!(named(&[galaxy, "https://www.gog.com/game/x"], |_| false), [link("GOG", "https://www.gog.com/game/x")]);
    }

    #[test]
    fn a_link_of_another_kind_or_with_a_quote_never_passes() {
        let odd = [
            "steam://run/1",
            "ms-msdt:/id",
            "file:///c:/x.exe",
            "https://store.steampowered.com/\"x",
            "http://store.steampowered.com/app/1",
            "https://store.steampowered.com.example/app/1",
            "https://elsewhere.example/app/1",
        ];
        assert!(named(&odd, |_| true).is_empty());
    }

    #[test]
    fn stores_print_by_the_name_users_know() {
        assert_eq!(["uwp", "origin", "UPLAY", "gog", "standalone"].map(store_name), ["XBOX", "EA", "UBISOFT", "GOG", "STANDALONE"]);
    }

    #[test]
    fn each_store_has_one_page_in_their_own_order() {
        let mixed =
            ["https://www.gog.com/game/x", "https://store.steampowered.com/app/1", "steam://store/1", "https://www.gog.com/en/game/x"];
        assert_eq!(
            named(&mixed, |scheme| scheme == "steam"),
            [link("STEAM", "steam://store/1"), link("GOG", "https://www.gog.com/game/x")]
        );
    }

    #[test]
    fn each_mark_is_found_by_its_path() {
        assert!(STORES.iter().all(|store| store_icon(store.icon).is_some_and(|mark| mark.starts_with(b"<svg"))));
        assert_eq!(store_icon("stores/none.svg"), None);
    }
}
