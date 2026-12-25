---
paths:
  - "crates/shell/**"
---

# shell

The GPUI UI: one entity per slice owns its state and emits events, views draw it and send its commands. Map and overlay have their own rules.

## Invariants
- An upward need comes as a slot or a function given at construction, never a name of the slice above (`run` cannot name `hotkeys`).
- One of each: `Settings`' `look.rs` writes `theme.json` and `looks.json`; `Cues` calls `sound`; `Runs::restart_elevated` restarts as administrator; `Present(Mode)` opens the update dialog; `Syncer::connected` says whether to speak of the store; `About::Link` holds the project's addresses. `shell` never names `drive`.
- Kit only: colors, type and spacing are `tokens(cx)`, `Text` roles and widgets. A text's role says what it is and its size is never set again; text in a fixed row is `clipped`. What the kit lacks is ours in `ui/` (`dialog`, `input`, `select`, `flash`, `menu`).
- A dialog is one of the window's `Dialogs`: its owner opens it and keeps the handle (`Kept`); the view draws the body only.
- A caption is `t(cx, key::X)`. A kept text follows a language change; a new `Texts` in the same language reloads nothing.
- Sources come only through `Arc<Registry>`, in `content_locale(cx)`: `Cached(Some)` shows at once, `Fresh(Err)` never empties a copy, a failure shows as `why`.
- Cheat values go one way: `Runs` → `Trainers`, one ordered writer per trainer. A row belongs to a sheet copy, a live command and its answer to an attempt. A tab selects a view, never a command target for a hidden trainer.
- Input and the overlay follow the game, not trainer progress. The game session ends on process exit or when its last trainer leaves. STOP saves before reset and holds the install and engines through cleanup.
- A hook handler only forwards to a channel: no GPUI call, no lock. `Hotkeys` owns every key, the app's and the trainers', and never names the overlay: `Layer` reads the app's on `GlobalsChanged`.
- Two hotkeys that fire on one press are a clash shown on both caps, never refused: `model::Trigger::co_fires` is the one test, the same the matcher acts on.
- A cheat's key hidden from the game (`Bound::hide`) is hidden only while the live game is in front, judged as it fires: another app in front still gets it.
- A held toggle keeps its release through a sibling joining or leaving. Key-up, capture or replacing its binding ends it. A late release belongs to the original attempt.
- Speed: what repaints often is its own entity; nothing `notify`s the page per frame or per record; rows are made on input, never in `render`; nothing loops while a run lasts; only lifecycle events (`changes_state`) rearm or republish. `Remote` publishes on the owners' events, never their notifies, once per burst.
- A map watch's screen (`remote::screen`) lists by its own `View`, never the desktop's, and starts over on another map copy (`base`). Each device keeps explicit layer switches across games and the style per map, never a preset's changes. The list counts the published content (scene and Found) and takes its views from the newest board state.
- Personal and pack photo previews require the PC's opt-in. Changing it retires the scene and its grants before a replacement can publish.
- Nothing reaches an account before its source's consent: `agreements.rs` alone opens it, from `Prefs` (`Settings::agreed`); what is owed and its record are `Settings`' (`owed`, `agree`), asked by the first run on a first start and by the agreements' dialog after; the risk agreement (everyone's) gates the remote panel. The sign-in password lives only in its field. Only `http(s)` links open.
- A tour's target is a `ui::anchor` const; the view names no tour. Its texts are `tour-{id}-{step}`, in the steps' order.
- A row Settings' search finds is drawn from what lists it (its `Setting`, or the data a `Named` row is made of) and anchored by it whenever its page is drawn; a row drawn only in some states is left out, else a find opens the page with nothing to show.
- A map's data is deleted only when asked, through `Maps::erase`, never while it is on screen. An update's restart is refused while a run is active.
- Startup notices wait for those before them (`ahead`): the first run and the agreements, setup, signed out, update; a `--game` exe and the tour wait for all of them. A first start is classified once, from the prefs `app` loads before the window (`PrefsFile`); its components' and sign-in's notices open only when asked.
- A new known failure: a `model::Trouble`, reported where it is seen, worded there; its dialog opens over anything.

## Traps
- `Page`, its `Pane` and `SettingsView` are drawn cached: an entity they read must be observed; a changed global reaches them only through `cx.refresh_windows()`.
- A row of the cheat list stays as drawn (`Row::memo`): what it shows notifies `CheatList` or an entity the row reads, or is part of `drawn` (`cheats/shown.rs`).
- A view's notify redraws every view above it; a child not drawn `cached` is made again with its parent; a cached view's box is the style given to `cached` alone.
- For a list with its own viewport, use `uniform_list` for equal heights or `v_virtual_list` for known mixed heights. A range callback may run just for measurement. Never assume a fixed height for wrapping text or editors.
- Inside a scrolling page, use `rows().uniform` for fixed-height rows or `ListBox::windowed` with cached offsets for options of known heights. The page owns scrolling and keyboard reveal. `window.use_keyed_state` drops a projection on unmount; key it by data revision.
- For long flat selects use `Dropdown::windowed`. Share the same label snapshot until the options change. Build option metadata and actions through `details`, not a loop over the whole menu.
- A dialog can still draw after `on_close`. Give each opening its own body entity for large result sets so the card releases them after exit and old callbacks cannot act on new rows.
- A view that reads an entity in `render` is redrawn on its every notify, hovers included (the fork's `Frame::readers`): the pane copies the sidebar's width through an observer.
- Use `rows().measured` for wrapping controls. Pass the host's scroll handle, a revision of row order, sorted tab rows and open anchors. Heights are estimates until mounted.
- The cheat list's menu, flash and picked rows hold an index, and a collection's edit is the sheet's: `CheatList::drop_state` on any trainer or game change. Keep drafts with `Printed`, never submit on eviction. Readouts do not change the outline; folds and hidden sections can change it without a `TrainerEvent`.
- `reload` (caches cleared) stops the run first.
- `keycap` and `clipped` cut text only inside a parent with `min_w_0`.
- A key no element binds reaches only the window root, when nothing has the focus.
- Ctrl+K, Ctrl+F and F1 come through `Page`'s keystroke observer, not bindings; Ctrl+F is Settings' search while its dialog is on top; over the game the HUD binds Ctrl+F itself.
- Header art sits under `image_cache(retain_all(id))`: `img`'s own cache keeps every picture decoded until quit. When the banner is the background, only the stage draws it. A library refresh can change the art without an `Opened` event.
- The mod table's column headings share the list's surface. A `sunken` fill paints a dark strip across translucent panels.
- `on_file_drop_exit` reaches only a hovered hitbox, never one under a dialog's scrim: `Drops` lets its target go in `render`, once `has_active_drag` is false.

## Decisions
- `Trainers` loads the open game's trainer only: the API cuts a client off after about ten trainer requests.
- A hidden game leaves the list, the phone's list and Recent, starred or not, but never a typed search: that is the way back to it.
- Every header control calls `occlude()`: GPUI picks the window control area by the first hitbox.
- Quit drops the tray icon first (quitting skips drops), stops all trainers in parallel and waits for every cleanup or one 5 s deadline.
- Game reports drive the display and relative inputs, never Reset, collections or Save Mods. A queued request wins until answered. The page with its HUD and a connected phone share one read a second, none while neither shows. A relative press then reads first, in the writes' order; a step whose value cannot be read is dropped, because a guess would put a wrong one in the game.
- Seasonal looks are separate patches by preset, never edits to the user's own. The calendar runs once at startup; only the default appearance changes automatically. A choice holds for one occurrence, keyed by its start year. Effects and title art follow the resolved look, not the calendar.
- A chip of a collection filters and turns nothing on; one collection is on at a time and owns only the mods it turned on, so switching leaves what the user set by hand. Its edit never touches the game: every control of an edited row goes through `CheatList::set_value`, `step` or `choose`.
- Value keys set one value or switch between two explicit values, never hold: a held value would owe a release across rebinds and could be saved as the next run's start.
- Impulse never starts the game it was started for (`Site::under_way`): its launcher may still be open, and a second start would open another. Under Wine every other game is the user's to start and its trainer only attaches: no launcher is in reach there. A trainer that must launch its game runs with neither.
