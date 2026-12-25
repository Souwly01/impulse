//! The different games of one title in an install (a trilogy, an expansion with its own executable). They are one row:
//! the user picks which is in use. Each is known by its record's version file, the same in every store and folder.

use std::{
    path::{Component, Path, PathBuf},
    sync::Arc,
};

use launchers::Found;
use model::{Install, Match, Origin, Ref, normalize_folder};

use super::{Choice, Game, GameId, Library, Release, Selections, executable, title, trainer_id};

/// One of an install's editions.
pub struct Edition<'a> {
    pub record: &'a Arc<model::Game>,
    /// Its version file in the install, as its choices are kept by.
    pub file: String,
}

impl Edition<'_> {
    /// What the source calls it; a base game has no name.
    pub fn name(&self) -> &str {
        self.record.edition.as_deref().unwrap_or_default()
    }
}

pub(super) fn file(record: &model::Game) -> Option<String> {
    Some(normalize_folder(Path::new(record.exe.as_deref()?)))
}

/// Whether `matched`'s game is in `install`: the record a picked executable was saved with may not be.
fn held(install: &Install, matched: &Match) -> bool {
    matched.build.is_some() || !install.origin.is_picked()
}

/// Whether `file`, which remote data names, is a program inside its install: it is started or shown at a user's press only.
pub(super) fn program(file: &Path) -> bool {
    file.extension().is_some_and(|kind| kind.eq_ignore_ascii_case("exe"))
        && file.components().all(|part| matches!(part, Component::Normal(_)))
}

impl Library {
    /// The game just added as `id` is the edition its executable runs; what it had from before is that of the file it is
    /// named by. `false`: it is one game.
    pub fn added(&self, id: &GameId, selections: &mut Selections) -> bool {
        let Some((game, edition)) = self.game(id).and_then(|game| Some((game, game.edition_started()?))) else { return false };
        let first = game.location().and_then(|folder| id.file_in(folder)).unwrap_or(&edition);
        selections.use_edition(id, first, &edition);
        true
    }
}

impl Game {
    /// Finds the editions its installs hold, the records of their matches from `record`; the one shown is told apart from
    /// them too.
    pub(super) fn tell_apart<'a>(&mut self, record: impl Fn(&Ref) -> Option<&'a model::Game>) {
        self.parts.clear();
        let Some(own) = self.record.clone().filter(|own| self.matches().any(|matched| matched.record != own.id)) else { return };
        let mut held: Vec<&model::Game> = vec![&own];
        for record in self.matches().filter_map(|matched| record(&matched.record)) {
            if title(record) == title(&own) && held.iter().all(|had| had.id != record.id) {
                held.push(record);
            }
        }
        let files: Vec<_> = held.iter().filter(|a| held.iter().any(|b| launchers::apart(a, b))).map(|record| file(record)).collect();
        self.parts = held.into_iter().filter(|record| files.contains(&file(record))).map(|record| Arc::new(record.clone())).collect();
    }

    /// Reads its installs as the edition `picked` where they have it: its matches first, the record shown its own. The
    /// user's own executable goes before it. Another install in use is read anew (`picked` is `None` until then).
    pub(super) fn use_edition(&mut self, picked: &str) {
        let started = self.edition_started();
        let used = started.as_deref().unwrap_or(picked);
        let parts = &self.parts;
        let part = |id: &Ref| parts.iter().find(|part| part.id == *id);
        for Found { install, matches } in [&mut self.install, &mut self.other].into_iter().flatten() {
            matches.sort_by_key(|matched| {
                (!held(install, matched), part(&matched.record).and_then(|part| file(part)).as_deref() != Some(used))
            });
        }
        let shown = self.install.as_ref().and_then(|found| part(&found.matches.first()?.record));
        if let Some(shown) = shown.filter(|shown| self.record.as_deref().is_none_or(|own| file(own) != file(shown))) {
            self.record = Some(shown.clone());
        }
        self.picked = Some(picked.into());
        self.judge();
    }

    /// Its record or one of its editions', by id.
    pub(super) fn part(&self, id: &Ref) -> Option<&model::Game> {
        self.record.iter().chain(&self.parts).map(Arc::as_ref).find(|record| record.id == *id)
    }

    /// `found`'s editions by name, the best match of each; none when it is one game.
    pub fn editions(&self, found: &Found) -> Vec<Edition<'_>> {
        let mut editions: Vec<Edition> = Vec::new();
        let held = found.matches.iter().filter(|matched| held(&found.install, matched));
        for record in held.filter_map(|matched| self.parts.iter().find(|part| part.id == matched.record)) {
            if let Some(file) = file(record).filter(|file| editions.iter().all(|had| had.file != *file)) {
                editions.push(Edition { record, file });
            }
        }
        if editions.len() < 2 {
            return Vec::new();
        }
        editions.sort_by_cached_key(|edition| edition.name().to_lowercase());
        editions
    }

    /// The edition its trainer choices are for, by its file: the picked one, or the one shown while that is gone.
    /// `None` until the user picks one.
    pub fn edition(&self) -> Option<String> {
        let picked = self.picked.as_deref()?;
        Some(self.edition_shown().unwrap_or_else(|| picked.to_owned()))
    }

    /// The file of the record shown.
    fn edition_shown(&self) -> Option<String> {
        file(self.record.as_deref()?)
    }

    /// The edition in use, by its file. Until the user picks one: the one their executable runs, else their trainer's.
    pub fn edition_used(&self) -> Option<String> {
        let trainers = || Some(self.edition_of(self.trainer_from()?.record.as_ref()?)?.file);
        let unpicked = || self.edition_started().or_else(trainers);
        self.picked.is_none().then(unpicked).flatten().or_else(|| self.edition_shown())
    }

    /// The name of the edition shown, where it is one.
    pub fn edition_name(&self) -> Option<&str> {
        self.record.as_deref().filter(|_| !self.parts.is_empty())?.edition.as_deref()
    }

    /// The files in the install in use of the editions neither shown nor `from`'s, once the user picked one.
    pub(super) fn other_editions(&self, from: Option<&Choice>) -> Vec<String> {
        let Some(found) = self.install.as_ref().filter(|_| self.picked.is_some()) else { return Vec::new() };
        let chosen = from.and_then(|from| self.edition_of(from.record.as_ref()?)).map(|edition| edition.file);
        let used = [self.edition_shown(), chosen];
        self.editions(found)
            .into_iter()
            .map(|edition| edition.file)
            .filter(|file| !used.iter().flatten().any(|used| used == file))
            .collect()
    }

    /// The edition of the install in use that has `record`, when it is not the one shown.
    pub fn edition_of(&self, record: &Ref) -> Option<Edition<'_>> {
        let found = self.install.as_ref().filter(|found| found.matches.iter().any(|matched| matched.record == *record))?;
        let file = file(self.parts.iter().find(|part| part.id == *record)?).filter(|file| self.edition_shown().as_ref() != Some(file))?;
        self.editions(found).into_iter().find(|edition| edition.file == file)
    }

    /// The edition the executable the user picked runs.
    pub(super) fn edition_started(&self) -> Option<String> {
        let Origin::Picked(exe) = &self.install_in_use()?.origin else { return None };
        self.edition_at(exe)
    }

    /// The edition `exe`, a file of the install in use, runs.
    pub fn edition_at(&self, exe: &Path) -> Option<String> {
        let found = self.install.as_ref()?;
        let path = normalize_folder(exe);
        let named = executable::relative(&found.install, &path)?;
        let part = |id: &Ref| self.parts.iter().find(|part| part.id == *id);
        found.matches.iter().filter_map(|matched| file(part(&matched.record)?)).find(|file| file == named)
    }

    /// The executable of `found`'s edition `file` with its record, when it takes the place of the one the user picked:
    /// that one runs another edition.
    pub fn edition_exe(&self, found: &Found, file: &str) -> Option<(PathBuf, Ref)> {
        let Origin::Picked(exe) = &found.install.origin else { return None };
        let path = normalize_folder(exe);
        let picked = executable::relative(&found.install, &path)?;
        let editions = self.editions(found);
        let edition = editions.iter().find(|edition| edition.file == file && file != picked)?;
        let own = Path::new(edition.record.exe.as_deref()?);
        let runs = editions.iter().any(|edition| edition.file == picked) && program(own);
        runs.then(|| (found.install.location.join(own), edition.record.id.clone()))
    }

    /// The title's other releases with a trainer, one per trainer, other than its own's.
    pub fn others(&self) -> impl Iterator<Item = &Release> {
        let own = self.record.as_deref().and_then(trainer_id);
        self.releases.iter().filter(move |release| trainer_id(&release.record) != own)
    }
}
