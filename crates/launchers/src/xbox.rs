use std::{
    cell::OnceCell,
    cmp::Reverse,
    collections::{HashMap, HashSet},
    fs, iter,
    path::{Path, PathBuf},
};

use anyhow::Result;
use model::{AppKind, Art, Image, Install};
use sha2::{Digest, Sha256};
use windows::{Win32::UI::Shell::SHLoadIndirectString, core::HSTRING};

use super::{
    command::{Ask, Command, plain},
    final_path, found, inside,
    registry::{self, CLASSES_ROOT, LOCAL_MACHINE, View},
    same_path,
    store::{Store, store},
};

pub const STORE: Store = store!("uwp", "XBOX");
/// The route of an app's page in Microsoft Store.
pub(crate) const PAGE: &str = "ms-windows-store://pdp/";
const PACKAGES: &str = r"Local Settings\Software\Microsoft\Windows\CurrentVersion\AppModel\Repository\Packages";
const PACKAGE_DATA: &str = r"SOFTWARE\Microsoft\Windows\CurrentVersion\AppModel\StateRepository\Cache\Package\Data";
const GAMING_PACKAGES: &str = r"SOFTWARE\Microsoft\GamingServices\PackageRepository\Package";
pub(crate) const MANIFEST: &str = "AppxManifest.xml";
const GAME_CONFIG: &str = "MicrosoftGame.config";

/// A family's package: it also holds resource packs and bundles.
struct Package {
    /// The main package wins, x64 first: (main, x64).
    rank: (bool, bool),
    /// Lower case.
    full: String,
}

/// This PC's Xbox and Microsoft Store packages, read once for discovery and a catalog's probe.
pub(crate) struct Packages {
    /// By `uwp:<package family name>`: the family's packages, best first, and whether one is a Gaming Services (GDK)
    /// game's.
    families: HashMap<String, (Vec<Package>, bool)>,
    games: HashSet<String>,
    /// Every package's other folders, read when a family is first taken.
    folders: OnceCell<HashMap<String, Vec<PathBuf>>>,
}

impl Packages {
    /// Blocking.
    pub(crate) fn read() -> Self {
        let games = gaming_packages();
        let packages = registry::open(CLASSES_ROOT, PACKAGES, View::Wow64);
        let names = packages.as_ref().and_then(|packages| packages.keys().ok());
        let mut families = HashMap::<String, (Vec<Package>, bool)>::new();
        for full in names.into_iter().flatten() {
            let Some((family, arch, resource)) = parse(&full) else {
                continue;
            };
            let full = full.to_lowercase();
            let (family, game) = families.entry(format!("uwp:{family}")).or_default();
            *game |= games.contains(&full);
            family.push(Package { rank: (resource.is_empty(), arch == "x64"), full });
        }
        for (family, _) in families.values_mut() {
            // Stable: of equal ranks, the first listed.
            family.sort_by_key(|package| Reverse(package.rank));
        }
        Self { families, games, folders: OnceCell::new() }
    }

    /// The families `admit` takes, told whether one is a GDK game's: each by its best package with a root folder
    /// (blocking).
    pub(crate) fn apps(&self, admit: impl Fn(&str, bool) -> bool) -> Vec<Install> {
        let Some(packages) = registry::open(CLASSES_ROOT, PACKAGES, View::Wow64) else {
            return Vec::new();
        };
        let taken = self.families.iter().filter(|(store_id, (_, game))| admit(store_id, *game));
        let chosen: Vec<_> = taken
            .filter_map(|(store_id, (family, _))| {
                family.iter().find_map(|Package { full, .. }| {
                    let key = registry::open(&packages, full, View::Wow64)?;
                    let root = PathBuf::from(registry::string(&key, "PackageRootFolder")?);
                    Some((store_id, full, root, registry::string(&key, "DisplayName")))
                })
            })
            .collect();
        if chosen.is_empty() {
            return Vec::new();
        }
        let folders = self.folders.get_or_init(package_folders);
        let apps = chosen.into_iter().filter_map(|(store_id, full, root, name)| {
            let gdk = self.games.contains(full);
            // A GDK game's root links to the folder its files are in, on any drive: that folder is the install.
            let location = gdk.then(|| final_path(&root)).flatten().unwrap_or_else(|| root.clone());
            let mut install = found(store_id, location.clone())?;
            for folder in iter::once(root).chain(folders.get(full).into_iter().flatten().cloned()) {
                if !same_path(&folder, &location) && !install.alternates.iter().any(|had| same_path(had, &folder)) {
                    install.alternates.push(folder);
                }
            }
            install.label = name.and_then(display_name);
            let (exe, dlc) = if gdk { config(&location) } else { (None, false) };
            install.exe = exe;
            // Each DLC is a package of its own: shown only when a record names it.
            if dlc {
                install.kind = AppKind::Extra;
            }
            install.art = Art { icon: logo_icon(&location, &install.alternates), ..Art::default() };
            Some(install)
        });
        apps.collect()
    }
}

/// A package's display name; an `@{...}` resource reference is read from its package (blocking).
fn display_name(raw: String) -> Option<String> {
    if !raw.starts_with('@') {
        return Some(raw);
    }
    let mut name = [0u16; 512];
    // SAFETY: the source is a NUL-ended wide string alive for the call; the buffer goes with its own length.
    unsafe { SHLoadIndirectString(&HSTRING::from(raw.as_str()), &mut name, None) }.ok()?;
    let len = name.iter().position(|&c| c == 0).unwrap_or(name.len());
    Some(String::from_utf16_lossy(&name[..len])).filter(|name| !name.is_empty() && !name.starts_with('@'))
}

/// A GDK package's config: the first executable it names, inside its install, and whether it is a DLC, which names
/// the game it belongs to (blocking).
fn config(location: &Path) -> (Option<String>, bool) {
    let xml = fs::read_to_string(location.join(GAME_CONFIG)).unwrap_or_default();
    let Ok(doc) = roxmltree::Document::parse(&xml) else { return (None, false) };
    let named = |tag: &str| doc.descendants().find(|node| node.has_tag_name(tag));
    (named("Executable").and_then(|node| inside(node.attribute("Name")?)), named("MainPackageDependency").is_some())
}

/// The GDK games' packages by lower-cased full name: the Gaming Services' value names.
fn gaming_packages() -> HashSet<String> {
    let key = registry::open(LOCAL_MACHINE, GAMING_PACKAGES, View::Wow64);
    let values = key.as_ref().and_then(|key| key.values().ok()).into_iter().flatten();
    values.map(|(name, _)| name.to_lowercase()).collect()
}

/// Every package's other folders by lower-cased full name: a GDK game may run from its `InstalledLocation`
/// or a mutable copy rather than the package root.
fn package_folders() -> HashMap<String, Vec<PathBuf>> {
    let packages = registry::children(LOCAL_MACHINE, PACKAGE_DATA, View::Wow64).into_iter();
    packages
        .filter_map(|(_, key)| {
            let full = registry::string(&key, "PackageFullName")?.to_lowercase();
            let folders =
                ["InstalledLocation", "MutableLink", "MutableLocation"].into_iter().filter_map(|name| registry::string(&key, name));
            Some((full, folders.map(|folder| PathBuf::from(folder.replace('/', "\\").trim_end_matches('\\'))).collect()))
        })
        .collect()
}

/// The icon of the first of `location` and `others` whose manifest names a logo (blocking).
fn logo_icon(location: &Path, others: &[PathBuf]) -> Option<Image> {
    iter::once(location).chain(others.iter().map(PathBuf::as_path)).find_map(|folder| {
        let logo = Manifest::read(folder).logo?;
        logo_file(folder, &logo).map(Image::File)
    })
}

/// A manifest's logo in `folder`: the file itself, else its largest `<name>.scale-<N>.<ext>` sibling (Playnite's
/// `GetUWPGameIcon`); none for a path that leaves the folder (blocking).
fn logo_file(folder: &Path, logo: &str) -> Option<PathBuf> {
    let file = folder.join(inside(logo)?);
    if file.is_file() {
        return Some(file);
    }
    let (stem, ext) = (file.file_stem()?.to_str()?.to_lowercase(), file.extension()?.to_str()?.to_lowercase());
    let scale = |name: &str| {
        let name = name.to_lowercase();
        let digits = name.strip_prefix(&stem)?.strip_prefix(".scale-")?.strip_suffix(&ext)?.strip_suffix('.')?;
        (!digits.is_empty() && digits.len() <= 9 && digits.bytes().all(|b| b.is_ascii_digit())).then(|| digits.parse::<u32>().ok())?
    };
    let siblings = fs::read_dir(file.parent()?).ok()?;
    let best = siblings.flatten().filter_map(|entry| Some((scale(entry.file_name().to_str()?)?, entry.path())));
    best.filter(|(_, path)| path.is_file()).max_by_key(|(scale, _)| *scale).map(|(_, path)| path)
}

pub(crate) fn command(ask: &Ask, _: Option<PathBuf>) -> Result<Option<Command>> {
    let family = ask.plain_id(b"._-")?;
    // The source's choice is remote data: only a plain one, else the manifest's.
    let app = ask.app.filter(|app| plain(app, b".")).map(str::to_owned).or_else(|| Manifest::read(ask.location).first_app);
    Ok(Some(open(family, app.as_deref())))
}

/// Opens a package's application, when plain, else `App`.
pub(crate) fn open(family: &str, app: Option<&str>) -> Command {
    let app = app.filter(|app| plain(app, b".")).unwrap_or("App");
    Command::uri(format!(r"shell:AppsFolder\{family}!{app}"))
}

pub(crate) fn page(family: &str) -> Option<String> {
    plain(family, b"._-").then(|| format!("{PAGE}?PFN={family}"))
}

/// What a package's manifest names.
#[derive(Debug, Default, PartialEq)]
pub(crate) struct Manifest {
    /// `<name>_<publisher id>` of its identity.
    pub(crate) family: Option<String>,
    pub(crate) first_app: Option<String>,
    /// The first application's logo path, as written.
    logo: Option<String>,
}

impl Manifest {
    /// The manifest in `dir`, empty when unreadable (blocking).
    pub(crate) fn read(dir: &Path) -> Self {
        fs::read_to_string(dir.join(MANIFEST)).map(|xml| Self::parse(&xml)).unwrap_or_default()
    }

    fn parse(xml: &str) -> Self {
        let Ok(doc) = roxmltree::Document::parse(xml) else { return Self::default() };
        let first = |tag: &str| doc.descendants().find(|node| node.has_tag_name(tag));
        let identity = first("Identity");
        let name = identity
            .and_then(|node| node.attribute("Name"))
            .filter(|name| name.bytes().all(|b| b.is_ascii_alphanumeric() || b".-".contains(&b)));
        let publisher = identity.and_then(|node| node.attribute("Publisher"));
        let app = first("Application");
        let visuals = app.and_then(|app| app.descendants().find(|node| node.tag_name().name() == "VisualElements"));
        let logo = visuals.and_then(|node| {
            ["Square150x150Logo", "Square70x70Logo", "Square44x44Logo", "Logo"]
                .into_iter()
                .find_map(|name| node.attribute(name).filter(|value| !value.trim().is_empty()))
        });
        Self {
            family: name.zip(publisher).map(|(name, publisher)| format!("{name}_{}", publisher_id(publisher))),
            first_app: app.and_then(|node| node.attribute("Id")).map(str::to_owned),
            logo: logo.map(str::to_owned),
        }
    }
}

/// The manifest in `dir` of a package the user has (blocking).
pub(crate) fn package_in(dir: &Path) -> Option<Manifest> {
    let manifest = Manifest::read(dir);
    manifest.family.as_deref().is_some_and(registered).then_some(manifest)
}

/// Whether the user has a package of `family` (blocking).
fn registered(family: &str) -> bool {
    let Some(packages) = registry::open(CLASSES_ROOT, PACKAGES, View::Wow64) else {
        return false;
    };
    packages.keys().into_iter().flatten().any(|full| parse(&full).is_some_and(|(of, ..)| of.eq_ignore_ascii_case(family)))
}

/// Windows' publisher id: the first 64 bits of the UTF-16 publisher's SHA-256, in its base32 (13 digits).
fn publisher_id(publisher: &str) -> String {
    const DIGITS: &[u8; 32] = b"0123456789abcdefghjkmnpqrstvwxyz";
    let utf16: Vec<u8> = publisher.encode_utf16().flat_map(u16::to_le_bytes).collect();
    let hash = Sha256::digest(&utf16);
    let bits = hash[..8].iter().fold(0u128, |bits, byte| (bits << 8) | u128::from(*byte)) << 1;
    (0..13).rev().map(|digit| char::from(DIGITS[(bits >> (digit * 5)) as usize & 31])).collect()
}

// Full name: name_version_arch_resourceId_publisherId; family: name_publisherId.
fn parse(full: &str) -> Option<(String, &str, &str)> {
    let parts: Vec<&str> = full.split('_').collect();
    let [name, _, arch, resource, publisher] = parts[..] else {
        return None;
    };
    Some((format!("{name}_{publisher}"), arch, resource))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parses_package_full_name() {
        let (family, arch, resource) = parse("Microsoft.Chelan_1.3385.0.0_x64__8wekyb3d8bbwe").unwrap();
        assert_eq!((family.as_str(), arch, resource), ("Microsoft.Chelan_8wekyb3d8bbwe", "x64", ""));
        let (_, _, pack) = parse("Game_1.0.0.0_neutral_split.scale-100_pub").unwrap();
        assert_eq!(pack, "split.scale-100");
        assert!(parse("not-a-package").is_none());
    }

    #[test]
    fn package_folders_of_this_machine_read_by_lower_cased_name() {
        // Whatever is installed: only the read is checked.
        let folders = package_folders();
        assert!(folders.keys().all(|full| *full == full.to_lowercase()));
        assert!(!folders.contains_key("no.such.package_1.0.0.0_x64__x"));
    }

    #[test]
    fn a_manifest_names_its_family_and_first_application() {
        let manifest = |identity: &str| {
            let xml = format!(
                "\u{feff}<?xml version=\"1.0\"?><Package xmlns=\"urn:x\"><Identity {identity} Version=\"1.0.0.0\"/><Applications>
                <!-- <Application Id=\"Old\"/> --><Application Id = 'HaloMCC' Executable=\"mcc.exe\"/><Application Id=\"Other\"/>
                </Applications></Package>"
            );
            Manifest::parse(&xml)
        };
        let microsoft = manifest(
            r#"Name='Microsoft.Chelan' Publisher="CN=Microsoft&#x20;Corporation, O=Microsoft Corporation, L=Redmond, S=Washington, C=US""#,
        );
        assert_eq!(microsoft.family.as_deref(), Some("Microsoft.Chelan_8wekyb3d8bbwe"));
        assert_eq!(microsoft.first_app.as_deref(), Some("HaloMCC"), "a commented one is none");
        let quoted = manifest(
            r#"Name="Claude" Publisher="CN=&quot;Anthropic, PBC&quot;, O=&quot;Anthropic, PBC&quot;, L=San Francisco, S=California, C=US, SERIALNUMBER=4860621, OID.2.5.4.15=Private Organization, OID.1.3.6.1.4.1.311.60.2.1.2=Delaware, OID.1.3.6.1.4.1.311.60.2.1.3=US""#,
        );
        assert_eq!(quoted.family.as_deref(), Some("Claude_pzs8sxrjxfjjc"));
        assert_eq!(publisher_id("CN=Microsoft Windows, O=Microsoft Corporation, L=Redmond, S=Washington, C=US"), "cw5n1h2txyewy");
        assert_eq!(manifest(r#"Name="a\b" Publisher="CN=x""#).family, None, "a name is letters, digits, dots and dashes");
        assert_eq!(Manifest::parse("<Package"), Manifest::default());
    }

    #[test]
    fn a_manifests_logo_is_the_first_non_empty_of_the_first_application() {
        let logo = |visuals: &str| {
            let xml = format!(
                "<Package xmlns=\"urn:x\" xmlns:uap=\"urn:y\"><Applications><Application Id=\"A\"><uap:VisualElements {visuals}/></Application>
                <Application Id=\"B\"><uap:VisualElements Logo=\"other.png\"/></Application></Applications></Package>"
            );
            Manifest::parse(&xml).logo
        };
        assert_eq!(logo(r#"Logo="l.png" Square44x44Logo="s44.png" Square150x150Logo="s150.png""#).as_deref(), Some("s150.png"));
        assert_eq!(logo(r#"Logo="l.png" Square150x150Logo=" " Square44x44Logo="s44.png""#).as_deref(), Some("s44.png"));
        assert_eq!(logo(r#"Logo="l.png""#).as_deref(), Some("l.png"));
        assert_eq!(logo(r#"DisplayName="x""#), None);
    }

    #[test]
    fn a_logo_is_the_file_else_its_largest_scale_and_stays_inside() {
        let dir = std::env::temp_dir().join(format!("impulse-logo-{}", std::process::id()));
        let assets = dir.join("Assets");
        fs::create_dir_all(&assets).unwrap();
        for name in
            ["Logo.scale-100.png", "LOGO.scale-200.PNG", "Logo.scale-x.png", "Logo.scale-400.jpg", "Logo.scale-.png", "Logos.scale-900.png"]
        {
            fs::write(assets.join(name), []).unwrap();
        }
        fs::write(assets.join("Plain.png"), []).unwrap();
        fs::write(assets.join("Plain.scale-200.png"), []).unwrap();
        let name = |logo: &str| logo_file(&dir, logo).map(|path| path.file_name().unwrap().to_str().unwrap().to_owned());
        assert_eq!(name("Assets/Logo.png").as_deref(), Some("LOGO.scale-200.PNG"));
        assert_eq!(name("Assets/Plain.png").as_deref(), Some("Plain.png"), "the file wins");
        assert_eq!(name("Assets/Missing.png"), None);
        assert_eq!(name(r"..\\Assets\\Plain.png"), None);
        assert_eq!(name(r"C:\\x.png"), None);
        fs::remove_dir_all(&dir).unwrap();
    }

    #[test]
    fn a_game_config_names_its_start_a_dlc_its_game_and_a_plain_name_stays() {
        let dir = std::env::temp_dir().join(format!("impulse-gdk-{}", std::process::id()));
        fs::create_dir_all(&dir).unwrap();
        let read = |xml: &str| {
            fs::write(dir.join(GAME_CONFIG), format!("\u{feff}<?xml version=\"1.0\"?><Game configVersion=\"1\">{xml}</Game>")).unwrap();
            config(&dir)
        };
        let game = |exe: &str| {
            read(&format!(r#"<ExecutableList><Executable Name="{exe}" Id="Game"/><Executable Name="Tool.exe"/></ExecutableList>"#))
        };
        assert_eq!(game("bin/Game.exe"), (Some(r"bin\Game.exe".into()), false));
        assert_eq!(game(r"..\Game.exe"), (None, false), "not inside");
        let dlc = r#"<DesktopRegistration><MainPackageDependency Name="Game.Main"/><ProcessorArchitecture>x64</ProcessorArchitecture></DesktopRegistration>"#;
        assert_eq!(read(dlc), (None, true));
        fs::remove_dir_all(&dir).unwrap();
        assert_eq!(config(&dir), (None, false));
        assert_eq!(display_name("Halo Infinite".into()).as_deref(), Some("Halo Infinite"));
    }

    /// Needs packages whose name is a resource reference (any desktop Windows): they resolve.
    #[test]
    #[ignore]
    fn resource_names_of_this_machine_resolve() {
        let packages = registry::open(CLASSES_ROOT, PACKAGES, View::Wow64).unwrap();
        let names =
            packages.keys().unwrap().filter_map(|full| registry::string(&registry::open(&packages, &full, View::Wow64)?, "DisplayName"));
        let (resolved, all): (Vec<_>, Vec<_>) =
            names.filter(|raw| raw.starts_with('@')).map(|raw| display_name(raw.clone()).ok_or(raw)).partition(Result::is_ok);
        println!("{} resolved, {} not: {:?}", resolved.len(), all.len(), all.iter().take(3).collect::<Vec<_>>());
        assert!(!resolved.is_empty());
    }

    /// Needs packages registered for this user with readable manifests (any desktop Windows).
    #[test]
    #[ignore]
    fn each_package_of_this_machine_is_found_by_its_own_manifest() {
        let packages = registry::open(CLASSES_ROOT, PACKAGES, View::Wow64).unwrap();
        for full in packages.keys().unwrap() {
            let (family, _, resource) = parse(&full).unwrap();
            let root = registry::open(&packages, &full, View::Wow64).and_then(|key| registry::string(&key, "PackageRootFolder"));
            let Some(root) = root.filter(|root| resource.is_empty() && Path::new(root).join(MANIFEST).is_file()) else { continue };
            let found = package_in(Path::new(&root)).and_then(|manifest| manifest.family);
            assert_eq!(found.map(|of| of.to_lowercase()), Some(family.to_lowercase()), "{root}");
        }
    }
}
