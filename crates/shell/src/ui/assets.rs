use std::borrow::Cow;

use client::library::store_icon;
use gpui_kit::{AssetSource, Result, SharedString, assets::Assets as KitAssets};

macro_rules! icons {
    (ours { $($name:ident = $file:literal),* $(,)? } kit { $($stock:ident = $kit:literal),* $(,)? }) => {
        #[derive(Clone, Copy)]
        pub enum Icon { $($name,)* $($stock),* }

        impl Icon {
            pub const fn path(self) -> &'static str {
                match self {
                    $(Self::$name => concat!("icons/", $file, ".svg"),)*
                    $(Self::$stock => concat!("icons/", $kit, ".svg")),*
                }
            }
        }

        fn bundled(path: &str) -> Option<&'static [u8]> {
            $(if path == concat!("icons/", $file, ".svg") {
                return Some(include_bytes!(concat!("../../assets/icons/", $file, ".svg")));
            })*
            None
        }

        #[cfg(test)]
        const STOCK: &[Icon] = &[$(Icon::$stock),*];
    };
}

icons! {
    ours {
        Settings = "settings",
        Keyboard = "keyboard",
        Volume = "volume",
        Phone = "phone",
        Warn = "warn",
        Pin = "pin",
        Snowflake = "snowflake",
        Numbers = "numbers",
        Star = "star",
        StarFill = "star-fill",
        ChevronDown = "chevron-down",
        ChevronRight = "chevron-right",
        ChevronLeft = "chevron-left",
        EyeOff = "eye-off",
        HandGrab = "hand-grab",
        Unlink = "unlink",
        Save = "save",
        SaveOff = "save-off",
        Info = "info",
        Lock = "lock",
        Code = "code",
        Help = "help",
        Expand = "expand",
        Shrink = "shrink",
        Play = "play",
        PlayOutline = "play-outline",
        Filter = "filter",
        Check = "check",
        WinMin = "win-min",
        WinMax = "win-max",
        WinRestore = "win-restore",
        Close = "close",
        Edit = "edit",
        Folder = "folder",
        External = "external",
        More = "more",
        MoreVertical = "more-vertical",
        Player = "player",
        PlayerArrow = "player-arrow",
        PlayerDot = "player-dot",
        Heading = "heading",
        Compass = "compass",
        Plus = "plus",
        Minus = "minus",
        Layers = "layers",
        Sidebar = "sidebar",
        Mods = "mods",
        Table = "table",
        Auto = "auto",
        Map = "map",
        Clock = "clock",
        Swords = "swords",
        Shield = "shield",
        Heart = "heart",
        Zap = "zap",
        Skull = "skull",
        Crosshair = "crosshair",
        Flame = "flame",
        Gem = "gem",
        Coins = "coins",
        Rocket = "rocket",
        Ghost = "ghost",
        Crown = "crown",
        Copy = "copy",
        Coffee = "coffee",
        Bug = "bug",
        Mail = "mail",
        Github = "github",
        Discord = "discord",
        Download = "download",
        File = "file",
        FileImport = "file-import",
        FilePlus = "file-plus",
        Place = "place",
        Camera = "camera",
        Eye = "eye",
        Trash = "trash",
        Navigation = "navigation",
        Flag = "flag",
        Bell = "bell",
        Cloud = "cloud",
        CloudOk = "cloud-ok",
        CloudOff = "cloud-off",
        Sync = "sync",
    }
    kit {
        Badges = "gallery-vertical-end",
        Cpu = "cpu",
        Drive = "hard-drive",
        FileText = "file-text",
        Palette = "palette",
        Replace = "replace",
        Search = "search",
        Sort = "sort-ascending",
        StarOff = "star-off",
        Undo = "undo-2",
    }
}

/// Impulse's icons and the stores' marks, then the kit's icons for stock components.
pub struct Assets;

impl AssetSource for Assets {
    fn load(&self, path: &str) -> Result<Option<Cow<'static, [u8]>>> {
        match bundled(path).or_else(|| store_icon(path)) {
            Some(bytes) => Ok(Some(Cow::Borrowed(bytes))),
            None => KitAssets.load(path),
        }
    }

    fn list(&self, path: &str) -> Result<Vec<SharedString>> {
        KitAssets.list(path)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_kit_has_every_stock_icon() {
        for icon in STOCK {
            assert!(matches!(KitAssets.load(icon.path()), Ok(Some(_))), "{}", icon.path());
        }
    }
}
