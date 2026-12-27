# EasyAutoLootEnabler Addon

## Overview
The EasyAutoLootEnabler addon is a simple World of Warcraft addon designed to ensure that the auto loot feature is always enabled when you log into the game. Auto loot allows you to automatically loot items from creatures and objects without having to click on each individual item.

## Features
- Automatically enables the auto loot feature upon logging into the game.
- Helps streamline looting gameplay by eliminating the need to manually loot each item.
- Optional per-character settings for enforcement, silent mode and one-time restoration.

## Installation
* **Download the Addon:** Download the ZIP file containing the addon.
* **Extract the ZIP File:** Place the `EasyAutoLootEnabler` folder directly inside the `Interface/AddOns` directory for your WoW client (`_retail_`, `_classic_era_`, or `_classic_` for MoP Classic). For WoW Forever live, use `World of Warcraft/_forever_/Interface/AddOns/EasyAutoLootEnabler`.
* **Verify Installation:** Fully restart World of Warcraft after installing the addon.
* **Enable the AddOn:** Make sure `EasyAutoLootEnabler` is enabled on the character select screen.

## Usage
Once installed and enabled, the addon automatically turns on the `autoLootDefault` setting when you log in. If auto loot is already enabled, it leaves the setting unchanged.

### Optional settings

Commands are `/eale` or `/easyautoloot`:

- `/eale on` enables login enforcement and enables auto-loot immediately; `/eale off` stops enforcement without changing the current game setting.
- `/eale silent on` suppresses automatic notifications; `/eale silent off` restores them.
- `/eale restore on` enables optional **one-time restoration per login/reload** if auto-loot is subsequently disabled. `/eale restore off` disables the watcher. The addon cannot distinguish another addon's change from a manual game-setting change, so the watcher repairs at most one change and unregisters before making its attempt. It will not keep fighting user changes or another addon.
- `/eale status` displays preferences and current readable CVar state.

Settings are stored separately per character. Default behavior is unchanged: enforce on login, print when it changes, and no subsequent restoration. Both modern and legacy CVar APIs are supported (see Blizzard's [CVar declarations](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/CVarDocumentation.lua)). Run `lua tests/smoke.lua` from the repository root for offline mock checks; live-client verification remains separate.

## Compatibility

- Retail 12.1.7: interface `120107`.
- Classic Era: interface `11509`.
- Mists of Pandaria Classic: interface `50504`.
- WoW Forever 1.60.1 (live): interface `16001`, with a dedicated `_Camelot.toc` manifest and a fallback in the base manifest.

WoW Forever support has not yet been verified in game. After installing, restart the client, disable auto loot, then log in and confirm that the addon enables it. Log in again with auto loot already enabled to confirm that no message is printed.

## Support
If you encounter any issues or have suggestions for improvements, please feel free to reach out or submit an issue on the addon's repository page.

## Contribution
Contributions are welcome! If you'd like to contribute, please fork the repository and submit a pull request with your proposed changes or improvements.

## License
This addon is released under the GPL-3.0 License. Feel free to use, modify, and distribute it as you see fit.
