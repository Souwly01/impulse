---
paths:
  - "crates/client/**"
---

# client

The app's logic without GPUI: what `shell`'s entities hold and decide, and the files that keep it. Data in, data out: blocking functions the caller runs off the UI thread, no executor of its own.

## Invariants
- Until the user agreed to a source's account terms (`Registry::consent`, per source, kept across its registrations), nothing that touches that account is polled; a source with no account waits for nothing. A registration's streams end when it is removed or replaced; the registry's lock is let go before a source is asked. A plugin enters and leaves only through `plugins::Plugins`, an engine through `engines::Engines` (on a first start none is built before `choose`), never while a run holds it.
- Keys are the source's ids: no code here splits a `Ref` or names a source, and no source id or name goes into a panel view. An id reaches a file name only through `storage::name`.
- An app file is a `Stored<T>` opened from its `Paths` entry, a constructor takes `&Paths`; `edit` saves at once, blocking: tiny files only. A new field is `#[serde(default)]`; a change of keys or shape is a new version with its step in `migrate` (but a game's key, below).
- `client::run` is the only code here that reaches `agent`, and names no source. `Runner::prepare` refuses before any game starts; with `Launch::Required` a running game is refused as `Restart` before `before_start` touches the install.
- One trainer per engine. Only pairs declared by `app` can share a game, checked against every occupied engine including starts and stops. A join validates the exact process against the new trainer's target, never discovers or launches another.
- A cheat is set on only while its parent is on, and sent on only once the session took the parent's activation; to rest it always can. A refused write goes back to the last value the session took, unless written since.
- A protocol change bumps `api::VERSION` and regenerates `web/panel/src/api.ts` (`IMPULSE_BLESS=1 cargo test -p client api`). `Devices` keeps token hashes only.
- Strings a frame prints are made once (`Game::name`, `Pack::badge`); `shell` shares them without a copy. `media` keeps an absence (404) as an empty file, not asked again until `forget_missing`.
- A program only the catalog names starts in place of a picked one by the user's click on its row alone (`Game::edition_exe`), and only an `.exe` inside the install.

### Map state
- A record's delete is a tombstone a later sync or import carries, never a removal; a removed pack is a tombstone first; an account import only adds. Change a pin only through `PinEdit`, `move_pin`, `place_pin`, `delete_pin`.
- A pack is a layer, keyed `<pack id>/<id>` in memory, never written into My map's files; its file is replaced whole. `Pack::parse` runs wherever a pack is read, reads are bounded, and a media file is kept only if its bytes are its name's.
- One writer per map across threads: `state::claim` (never waits); a board that holds the map merges in memory instead.
- Sync merges, it never overwrites: each PC writes only its own bundle and merges the others' (last stamp wins, a delete at an equal one); a bundle of a newer `v` is left as it is; the `Cursor` moves on only after a merge is on disk. A file no map names leaves the store only after `GRACE_MS`, in a round that took everything whole.
- A map's first load takes over 0.7's folder or the older file whole; the older files are never written or removed. An export holds no account id.

### Hotkeys
- `bindings.json` takes over `hotkeys.json` and `overlay.json` once, only when it is missing (not unreadable); the older files are never written.
- A choice is a stamped record over the source's default; a reset or an unset moves a layer's `since` (and `blank`), never removes records, so a merge can order them. Stamps only grow (`storage::stamp`).
- A value key is one record keyed by the stamp it was made at, never by an index nor reused: a merge takes it whole, so a value never pairs with another PC's keys; its removal is a tombstone (`value: None`).
- The sync carries each PC's `keys-<device>.json` (`bindings::wire`): the layers, never `enabled` nor `game_only`. Its bytes are sorted (an unchanged document is not sent); a newer `v` of this PC's own is never written over.

## Decisions
- A physical install can hold multiple titles, even with one version file. Only collection members scope the install key by source and title, never by trainer rank. A missing catalog must not merge their state.
- A title's editions in one install (`library::edition`) are one row, each known by its version file, not its record: a newer record keeps its choices. Which is in use is saved only once the user picks; until then all is as with one game, the process search too. The user's own executable goes before it, and one gone from the install lends its choices to no other.
- Game source (`Library::sources`) lists what the scan found, never a store's link: any launcher's install shows there with no catalog, one title by name then.
- State under an older key follows its relocated pick before its catalog row, through the loaded owners: a versioned step would hide every other file from an older build, `disk::VERSION` being one.
- An install's state moves to its new folder only on a scan's evidence (`installs::moved`: the kept install's folder gone from a parent still there, one new install of its app), never because the list lacks a row: an unplugged drive, an unreadable library or a second copy look the same in the list.
- The program the user chose to attach to is a file name per edition (`selection.json`), and goes over the target of every trainer of the game, in any folder: what a launcher starts may lie outside the install, and move.
- A game's trainer is chosen per engine (`selection.json`). `trainer-links.json` is taken once as pending links, each given its engine when a listed trainer names it (a `Ref` does not say its engine), and is never written. A chosen release is kept per game and trainer (`games.json`) only until a newer one comes out: an old one kept for good would hide the trainer's updates.
- `games`, `sign_in`, `form`, `log_in` are the first source's: one game source is assumed; a second one needs them merged.
- Sync files are one object each (`f-<name>`), never packed: already compressed, and one copy serves every map and PC.
- A view, `Preset.pack` and packs are not synced (a view is this device's; packs not yet).
- A pin download's room is measured once: what browsing stores meanwhile waits for the next sweep. Counting every writer took a global lock and rescans.
- Steps preserve fractional starts as well as fractional strides. Numeric presets keep source order and use their actual values, not option indices.
- A row's thumbnail is a 96 px square file cut from the launcher's local cover, else its icon (an exe's through `pe::icon`), made by the scan only (`media::thumbnail`): `img` keeps every picture decoded until quit, and the kept list at start never waits on a decode. A source that gives none is an empty square, not read again.
