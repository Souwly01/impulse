//! A game's trainer per engine: what each engine would run and be asked for, the one in use or not.

use launchers::Found;
use model::{EngineId, Match, Offer, Origin, StoreId};

use super::{Choice, Game, Stamp, Support};
use crate::run::Site;

impl Game {
    /// The trainer used in `engine` instead of its own's (`trainer_from` for the one in use).
    pub(super) fn choice_for(&self, engine: &EngineId) -> Option<&Choice> {
        let tab = self.tabs.iter().find(|tab| tab.engine == *engine)?;
        tab.current.as_ref().filter(|from| from.instead_of(self.record_id()))
    }

    /// The trainer `engine` uses (`offer` for the one in use).
    pub fn offer_for(&self, engine: &EngineId) -> Option<&Offer> {
        match self.choice_for(engine) {
            Some(from) => Some(&from.offer),
            None => self.record.as_ref()?.trainer.as_ref().filter(|own| own.engine == *engine),
        }
    }

    /// What `engine`'s trainer copy is asked for (`stamp` for the one in use).
    pub fn stamp_for(&self, engine: &EngineId) -> Stamp {
        self.verdict(self.offer_for(engine), self.choice_for(engine)).2
    }

    /// What a run of `engine`'s trainer starts (`target` for the one in use).
    pub fn target_for(&self, engine: &EngineId) -> Option<Site> {
        self.target_from(self.choice_for(engine))
    }

    /// The install through the selected trainer's launcher, and what its record reads of it.
    pub fn target(&self) -> Option<Site> {
        match &self.engine {
            Some(engine) => self.target_for(engine),
            None => self.target_from(None),
        }
    }

    fn target_from(&self, from: Option<&Choice>) -> Option<Site> {
        let found = self.install.as_ref()?;
        let mut install = found.install.clone();
        if let Some(id) = Self::launcher_from(found, from) {
            install.origin = Origin::Launcher(id.clone());
        }
        let matched = Self::matched_from(found, from).cloned();
        Some(Site { install, matched, except: self.other_editions(from), process: self.process.clone(), under_way: false })
    }

    /// The chosen record's match when `found` is one of its, else the shown one's.
    pub(super) fn matched_in<'a>(&self, found: &'a Found) -> Option<&'a Match> {
        Self::matched_from(found, self.trainer_from())
    }

    /// The launcher that starts `found` for the trainer's record; `None` for a picked executable.
    pub(super) fn launcher<'a>(&self, found: &'a Found) -> Option<&'a StoreId> {
        Self::launcher_from(found, self.trainer_from())
    }

    fn matched_from<'a>(found: &'a Found, from: Option<&Choice>) -> Option<&'a Match> {
        let chosen = from.and_then(|from| from.record.as_ref());
        chosen.and_then(|record| found.matches.iter().find(|matched| matched.record == *record)).or(found.matches.first())
    }

    fn launcher_from<'a>(found: &'a Found, from: Option<&Choice>) -> Option<&'a StoreId> {
        Self::matched_from(found, from).and_then(|matched| matched.via.as_ref()).or(found.install.origin.store_id())
    }

    /// The build's support, the mods and the stamp of running `offer`, lent by `from` when another record's.
    pub(super) fn verdict(&self, offer: Option<&Offer>, from: Option<&Choice>) -> (Support, u32, Stamp) {
        let build = self.install.as_ref().and_then(|found| Self::matched_from(found, from)).and_then(|matched| matched.build);
        let support = match (offer.map(|offer| offer.builds.as_deref()), build) {
            (None, _) => Support::NoTrainer,
            (Some(None), _) => Support::NotChecked,
            (Some(Some(builds)), Some(build)) if builds.contains(&build) => Support::Ready,
            // Another store's builds are not an update of this one.
            (Some(_), Some(_)) if from.is_none() => Support::UpdatePending,
            (Some(_), _) => Support::Unverified,
        };
        let stamp = Stamp {
            trainer: offer.map(|offer| offer.id.clone()),
            revision: offer.and_then(|offer| offer.revision.clone()),
            build,
            version: None,
        };
        (support, offer.map_or(0, |offer| offer.cheats), stamp)
    }
}

#[cfg(test)]
mod tests {
    use std::sync::Arc;

    use model::{Imported, Offer, Ref};

    use super::super::{
        Chosen, rows,
        tests::{found, paths, record},
    };
    use super::*;

    fn engine(name: &str) -> EngineId {
        EngineId::new(name).unwrap()
    }

    #[test]
    fn each_engine_resolves_its_own_trainer_stamp_and_target() {
        let (own, lent) = (record("wand:2", "t", "gog:1", Some(&[5])), record("wand:3", "t", "gog:1", Some(&[7])));
        let mut lent = lent;
        lent.trainer.as_mut().unwrap().engine = engine("x");
        let table = Imported {
            offer: Offer {
                id: Ref::parse("tables:a").unwrap(),
                engine: engine("ce"),
                cheats: 9,
                builds: None,
                revision: None,
                retired: false,
            },
            name: "Echoes".into(),
            file: None,
            imported: None,
            code: None,
        };
        let install =
            found(model::Origin::Launcher(StoreId::parse("gog:1").unwrap()), "c:/games/echoes", &[(&own.id, Some(5)), (&lent.id, Some(7))]);
        let mut list = rows::list(&Arc::new(vec![own, lent]), vec![install], Vec::new(), Vec::new(), &mut Default::default(), &paths());
        let chosen = |_: &_| Chosen {
            active: Some(engine("e")),
            engines: vec![(engine("x"), Ref::parse("wand:3"), Vec::new()), (engine("ce"), Ref::parse("tables:a"), Vec::new())],
            ..Chosen::default()
        };
        list.relink(chosen, std::slice::from_ref(&table), &[engine("e"), engine("x"), engine("ce")]);
        let game = &list.games[0];
        assert_eq!(game.engine, Some(engine("e")));
        assert_eq!(game.stamp, game.stamp_for(&engine("e")));
        assert_eq!(game.target().unwrap().matched, game.target_for(&engine("e")).unwrap().matched);
        let id = |engine_id: &str| game.offer_for(&engine(engine_id)).map(|offer| offer.id.to_string());
        assert_eq!((id("e").as_deref(), id("x").as_deref(), id("ce").as_deref()), (Some("wand:2"), Some("wand:3"), Some("tables:a")));
        assert!(game.offer_for(&engine("none")).is_none());
        let (e, x) = (game.stamp_for(&engine("e")), game.stamp_for(&engine("x")));
        assert_eq!((e.build, x.build), (Some(5), Some(7)));
        assert_eq!(x.trainer.map(|trainer| trainer.to_string()).as_deref(), Some("wand:3"));
        let record_of = |engine_id: &str| game.target_for(&engine(engine_id)).unwrap().matched.map(|matched| matched.record.to_string());
        assert_eq!((record_of("e").as_deref(), record_of("x").as_deref()), (Some("wand:2"), Some("wand:3")));
    }
}
