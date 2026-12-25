---
paths:
  - "crates/launchers/**"
---

# launchers

The installed games, from each launcher's own records, and the start of a game.

## Invariants
- Launchers' files and registry are only read. Discovery works without a catalog; only what a catalog alone can name (EA, standalone, packages outside Gaming Services) waits for one.
- Nothing a shell parses: a launcher runs by its absolute path from its registry key through `ShellExecuteW`, arguments apart. Only plain ids reach a URI or an argument (a `steam://` URI takes only a number; Epic's id is percent-encoded); a bad id is an error, never a launch.
- `store_links` takes links from a remote catalog: a store app's route only while Windows has a handler for its scheme, else an `https://` page on a known store host; never another scheme, route or host, nor odd characters. GOG without Galaxy gets our own search link, of the encoded name.
- The trainer's start arguments are remote text: a control character in ones a command line gets is an error; each store takes them its own way (its module's `command`; `start.rs`' tests hold each), never through a shell.
- A standalone launcher file is the catalog's: never run. EA and standalone games are not started.
- Every `Match` is made by `matched` (the build as Wand reads each kind) and every `Found` install goes through `settled` (`with_final_path`: the location's final path among its `alternates`; and its anti-cheat read).

## Traps
- A store id is shared by a game's editions and by a collection's games: a record the launcher's name does not name gives way only to one with the same files (`same_install`); a collection's games all stay, one install's matches.
- Another version file in a title's record is another game only within one store and when the source names them apart (`apart`): most such records are one game's files in different stores, or its builds.
- Registry views: launchers write under `WOW6432Node` (`View::Wow32`); packaged apps are in the 64-bit view.
- Under Proton the prefix holds a stub Steam, which lists the libraries as Wine names them: the running game's as `S:`, a folder of `Z:`, with no app metadata of its own (`steam::once`). Linux paths are read as `Z:` (`steam::from_unix`); `STEAM_COMPAT_LIBRARY_PATHS` adds the libraries Steam launched the game with, each path its `steamapps`.
- An EA version file under `__Installer` is the installer's own: it names no game.
- A GDK stub run directly exits: a picked executable under a package the user has starts through the package.
- A start returns once the shell has it, not when the game runs: the wait after it is needed. `ShellExecuteW` succeeds above 32.
- Wand reads the disk and registry as the user, not SYSTEM: its path resolves and file times are the user's, as ours.
- Steam replaces `appinfo.vdf` with 256 shards in `appcache/appinfo` at format 0x2a. Losing that cache hides art and makes runtimes look like games.
- Newer Steam apps keep library art under a hashed folder (`appinfo` `library_assets_full`): the plain CDN path 404s; `shared.steamstatic.com/store_item_assets` serves both.

## Decisions
- Installs match Wand's: one launcher install per game, of the store id its record lists first; Wand's installed gate (no build from the version file, not one), but a package's file that is there and refuses reading (a protected Xbox folder) is one, its build unknown. Unlike Wand, a record naming no version file is one, since another release's trainer may serve it.
- Steam starts with the launch option its app record describes as without anti-cheat, when there is one.
- A new launcher is one module: `STORE` (its name and mark), listed in `store::STORES`; `apps()`, added to `discover` (to `probe` when it needs a catalog) through `timed`, as a slow scan shows in the debug log; `command()`, added to `start::store`, when its games start; `page()`, added to `store::page`, when it shows one.
- GOG's search page, not the game's: its web page is by a slug the catalog does not name.
- Store marks are Simple Icons' (CC0), never taken from another app.
- An `Install`'s label is only what the launcher records (Rockstar records none); a folder's name is a fallback of whoever shows it.
- Installs at one location are one `Found`, the first launcher's in `discover`'s order: its id anchors every title there. Its missing art and its folders come from the others there (Epic's Ubisoft games); a record found through another one there that starts games starts through it (`Match::via`), as Wand's install of it would: the trainer's start arguments are for it.
- An Xbox family is a game when one of its packages is a Gaming Services one, but for a DLC, each a package of its own (its `MicrosoftGame.config` names a `MainPackageDependency`); a Steam app of an unknown type is a game: a wrong `Extra` hides a game.
- An install's art is its launcher's own, read as Playnite reads it (the file in Steam's `librarycache` first); the start exe's icon is the last icon, never a catalog's version file (remote data names it). Anti-cheat comes from Steam's app record and marker names in a few named folders, never a walk.
