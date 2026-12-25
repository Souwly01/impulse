//! The game a launcher's wrapper handed over waits behind the startup notices: a first start that lacks a part or
//! the sign-in holds it until they are done or closed (closed, it starts without the trainer). A start with all
//! there and an account kept goes straight on.

use gpui_kit::{App, Context, Entity};

use super::SignedOut;
use crate::{
    account::Account,
    run::{Hosted, Pending, Runs},
};

pub struct HostedGame {
    /// Taken as the game starts.
    game: Option<Hosted>,
    signed_out: Entity<SignedOut>,
    account: Entity<Account>,
    runs: Entity<Runs>,
}

impl HostedGame {
    pub fn new(game: Hosted, signed_out: Entity<SignedOut>, account: Entity<Account>, runs: Entity<Runs>, cx: &mut Context<Self>) -> Self {
        cx.observe(&signed_out, |hosted, _, cx| hosted.release(cx)).detach();
        cx.observe(&account, |hosted, _, cx| hosted.release(cx)).detach();
        let mut hosted = Self { game: Some(game), signed_out, account, runs };
        hosted.release(cx);
        hosted
    }

    /// A notice before the update's is up or may yet come, or the first sign-in has no account to show yet.
    fn held(&self, cx: &App) -> bool {
        let account = self.account.read(cx);
        self.signed_out.read(cx).ahead(cx) || (account.trying() && account.user().is_none())
    }

    fn release(&mut self, cx: &mut Context<Self>) {
        if self.game.is_none() || self.held(cx) {
            return;
        }
        let Some(Hosted { exe, start }) = self.game.take() else { return };
        log::info!("starting the hosted game {}", exe.display());
        if start(cx) {
            self.runs.update(cx, |runs, cx| runs.resume(Pending::Exe(exe), cx));
        }
    }
}
