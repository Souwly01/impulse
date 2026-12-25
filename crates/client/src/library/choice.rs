//! A game's choice per engine: its own record's trainer, another record's or an import.

use std::{collections::HashMap, sync::Arc};

use model::{EngineId, Imported, Offer, Ref};

use super::{Chosen, Game, release_of};

/// The trainer a game uses instead of its own: another record's, or one the user imported.
#[derive(Clone, PartialEq)]
pub struct Choice {
    pub offer: Offer,
    /// What shows of it: the record's store and edition as printed, or the import's name.
    pub name: Arc<str>,
    /// The catalog record it is from; `None` for an import.
    pub record: Option<Ref>,
}

impl Choice {
    /// `record`'s trainer, when it has one.
    pub fn record(record: &model::Game) -> Option<Self> {
        Some(Self { offer: record.trainer.clone()?, name: release_of(record).into(), record: Some(record.id.clone()) })
    }

    pub fn imported(imported: &Imported) -> Self {
        Self { offer: imported.offer.clone(), name: imported.name.as_str().into(), record: None }
    }

    /// Whether it is another trainer than the one of `own`, the game's record.
    pub fn instead_of(&self, own: Option<&Ref>) -> bool {
        self.record.is_none() || self.record.as_ref() != own
    }

    /// What a choice keeps: its record's id, else the import's offer.
    pub fn names(&self) -> &Ref {
        self.record.as_ref().unwrap_or(&self.offer.id)
    }
}

/// What a game has of one engine: the trainer in use there (its own record's when none is chosen), and its others.
#[derive(Clone, PartialEq)]
pub struct Tab {
    pub engine: EngineId,
    pub current: Option<Choice>,
    pub kept: Vec<Choice>,
}

impl Tab {
    /// The one in use first, then the kept.
    pub fn choices(&self) -> impl Iterator<Item = &Choice> {
        self.current.iter().chain(&self.kept)
    }
}

/// `game`'s engine in use and what it has of each engine. The engine in use is one that is on: the chosen one, else its
/// own trainer's, else the first with a trainer, else the first.
pub(super) fn resolve(game: &Game, chosen: Chosen, on: &[EngineId], choices: &Choices) -> (Option<EngineId>, Vec<Tab>) {
    let mut tabs: Vec<Tab> = chosen
        .engines
        .into_iter()
        .map(|(engine, current, kept)| {
            // A saved link cannot assign an offer to a different runtime.
            let find = |id: &Ref| choices.get(id).filter(|choice| choice.offer.engine == engine);
            Tab { current: current.as_ref().and_then(find), kept: kept.iter().filter_map(find).collect(), engine }
        })
        .collect();
    let own = game.record.as_deref().and_then(Choice::record);
    if let Some(own) = &own {
        match tabs.iter_mut().find(|tab| tab.engine == own.offer.engine) {
            Some(tab) => {
                tab.current.get_or_insert_with(|| own.clone());
            }
            None => tabs.push(Tab { engine: own.offer.engine.clone(), current: Some(own.clone()), kept: Vec::new() }),
        }
    }
    tabs.retain(|tab| tab.current.is_some() || !tab.kept.is_empty());
    let is_on = |engine: &EngineId| on.contains(engine);
    let first = || tabs.iter().find(|tab| tab.current.is_some() && is_on(&tab.engine)).map(|tab| tab.engine.clone());
    let engine = chosen
        .active
        .filter(is_on)
        .or_else(|| own.map(|own| own.offer.engine).filter(is_on))
        .or_else(first)
        .or_else(|| on.first().cloned());
    (engine, tabs)
}

impl Game {
    pub(super) fn trainer_ids(&self) -> impl Iterator<Item = &Ref> {
        self.tabs.iter().flat_map(Tab::choices).map(Choice::names)
    }

    /// Whether it uses a trainer for none of its launcher's records while its own has a live one: likely chosen by
    /// mistake (#123). The user's own executable may be any store's.
    pub fn misses_own_trainer(&self) -> bool {
        let own = self.record.as_ref().and_then(|record| record.trainer.as_ref()).filter(|own| !own.retired);
        let (Some(from), Some(found), Some(own)) = (self.trainer_from(), &self.install, own) else { return false };
        let another = from.offer.engine == own.engine && from.offer.id != own.id;
        let elsewhere = from.record.as_ref().is_some_and(|record| found.matches.iter().all(|matched| matched.record != *record));
        another && elsewhere && !found.install.origin.is_picked()
    }
}

enum Listed<'a> {
    Record(&'a model::Game),
    Import(&'a Imported),
}

pub(super) struct Choices<'a>(HashMap<Ref, Option<Listed<'a>>>);

impl Choices<'_> {
    pub(super) fn get(&self, id: &Ref) -> Option<Choice> {
        match self.0.get(id)?.as_ref()? {
            Listed::Record(record) => Choice::record(record),
            Listed::Import(imported) => Some(Choice::imported(imported)),
        }
    }
}

/// Only requested choices, first trainer-bearing record before first import.
pub(super) fn lookup<'a, 'id>(catalog: &'a [model::Game], imports: &'a [Imported], ids: impl Iterator<Item = &'id Ref>) -> Choices<'a> {
    let mut choices: HashMap<_, _> = ids.map(|id| (id.clone(), None)).collect();
    let mut missing = choices.len();
    if missing == 0 {
        return Choices(choices);
    }
    let records = catalog.iter().filter(|game| game.trainer.is_some()).map(|game| (&game.id, Listed::Record(game)));
    let tables = imports.iter().map(|table| (&table.offer.id, Listed::Import(table)));
    for (id, listed) in records.chain(tables) {
        if let Some(slot @ None) = choices.get_mut(id) {
            *slot = Some(listed);
            missing -= 1;
            if missing == 0 {
                break;
            }
        }
    }
    Choices(choices)
}
