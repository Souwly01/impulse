---
paths:
  - "crates/agent/**"
---

# agent

The game's process: find it, check what may enter it, load a DLL into it, start an export. Windows, x64 and x86 (WOW64) targets.

## Invariants
- A process is its `Process` (pid, image path, creation time), never a pid alone: a reused pid has another time. Every remote operation first opens a handle and calls `process::verify` on it; `load` then refuses an image of the other architecture.
- A DLL enters a game only as an `Image`: a `.dll` (`LoadLibraryW` appends the extension and would load a sibling), Authenticode-signed by one of `publishers` (the signer's display name), held open without write or delete sharing while the value lives, its final path on a local drive. No constructor from a bare path; `Image::unchecked` exists only under `cfg(test)` or `test-support`, which only dev-dependencies enable. A `Program` is an `.exe` that never enters a game, its signature embedded.
- No handle crosses the interface, only data (`Process`, `Image`, bytes, strings), so it can later run as a helper in a Proton prefix. Age, working set and command lines never leave the crate.
- This process never loads through another one, and never elevates: a game run as administrator is refused to a plain process; the caller restarts the app as administrator.
- `cert_sha256` never relaxes the signature check: it only answers certificate property 107 where Wine's crypt32 lacks it, patches only a module whose header is that file's, and a probe that cannot say leaves the target alone.
- Marks: a denied open for `load` or `map` while we are plain and the target's token is elevated or unreadable is `Elevation`; any other denial is `Protected` (a game's protection stripping rights is not lifted by elevation); another architecture is `Architecture`.
- `of`, `all`, `end`, `needs_elevation`, `Image::open` and `load` block: callers use `blocking::unblock`.

## Traps
- After a loader timeout `load` leaves the remote path buffer and keeps the file lock until exit (`keep_locked`): the remote thread may still open the file. The argument copy stays in the target: the thread reads it after `load` returns.
- `exit` wakes and unregisters off the callback thread. Unregister can wait for that callback, so the slot and process handle travel with it to the blocking pool.
- The module is found by its full path through `EnumProcessModulesEx`: a Toolhelp snapshot fails when any module path exceeds MAX_PATH. The remote thread's exit code is only half the module handle.
- `LoadLibraryW`'s address is ours in an x64 target (kernel32 maps at one address per boot). A WOW64 target's is its 32-bit kernel32's base plus the RVA in the SysWOW64 file, recorded under System32 (redirected), so found by file name.
- A junk import name often points at mapped memory: `imports` tests that names are text, not that they can be read.
- Image paths compare case-insensitively; creation time is in 100 ns ticks.
- Capture `last_os_error` and restore a stripped stub before dropping the protection guard (`VirtualProtect` and `FlushInstructionCache` overwrite `GetLastError`); map negative `NTSTATUS` with `RtlNtStatusToDosError` so `STATUS_ACCESS_DENIED` marks `Protected`.
- `x64` asks the process, never its exe: a GDK game's is unreadable. System executables are catalog-signed, so a `Program` must carry an embedded signature.
- Wine has no `ProcessCommandLineInformation`: `command_line` fails for every process there, so a target with arguments (Wand's `cliArgs`) never matches under Proton.
- Under Proton a game Impulse was not started for comes first, Impulse beside it. Steam's Play (`waitforexitandrun`) waits until nothing runs in the prefix, and each runtime container is a user namespace of its own: Wine's server, in the container that opened the prefix, may write only to processes there, so a game started after Impulse answers `Protected`.
- `proton run` beside a game removes the `S:` drive the game runs from unless it gets the game's `STEAM_COMPAT_INSTALL_PATH` and `STEAM_COMPAT_LIBRARY_PATHS`; `runinprefix` leaves the prefix alone.
- A pure new-WoW64 Wine (no `i386-unix`) fails `EnumProcessModulesEx` on a 32-bit process (`ERROR_PARTIAL_COPY`), so `load` cannot reach one; Proton's split WoW64 lists its modules.

## Decisions
- A garbled import table stays hidden after the attach: the next attach to the same process walks it again.
- Revocation is not checked: it needs the network, and a trainer must start offline.
- Protected processes that cannot be opened are skipped by the search, not errors; `nearby` names them once a wait runs out, for a run closed to us is not a game that never started.
- `watch` wakes on a top-level window of a matching process shown or brought to the front and on the match's exit, never on a timer: a program that never has such a window is not seen (games do). Shown alone is not enough: a window made visible through its style (Dawn of War) sends no show event.
- A program Impulse starts in a game's place is followed by its job (`family`), never by its own process: a launcher starts the game and is gone. The job lets a program leave it, which else would fail to start.
