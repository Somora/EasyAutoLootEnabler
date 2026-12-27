# EasyAutoLootEnabler Changelog
All notable changes to this project will be documented in this file.

## Version 1.23

- Add per-character enforcement opt-out and silent notification preference.
- Add optional one-time restoration after a matching CVar change, avoiding repeated competing writes.
- Add slash commands and regression coverage for persistent preferences, silent mode and restoration guard.

## Version 1.22

- Target Retail 12.1.7 (interface 120107); validated with mock regression tests, not in-game. Update existing Classic client interface values to their current builds.
- Correct the case-sensitive manual changelog and packaging exclusion.
- Add modern and legacy CVar login regression checks.
- Include the existing repository license and exclude development tests from the runtime package.

## Version 1.0 (2024-02-10):
- Initial release of EasyAutoLootEnabler.
- Automatically enables auto loot upon logging into the game.

## Version 1.01 (2024-03-24):
- Updated addon for patch 10.2.6 (Plunderstorm).

## Version 1.02 (2024-05-08):
- Updated addon for patch 10.2.7 (The Dark Heart).

## Version 1.03 (2024-07-24):
- Updated addon for The War Within expansion.

## Version 1.04 (2024-08-15):
- Updated addon for The War Within build version 110002.

## Version 1.05 (2024-12-19):
- Updated addon for The War Within build version 110007.

## Version 1.06 (2025-02-26):
- Updated addon for The War Within build version 110100. (Undermine(d))

## Version 1.07 (2025-04-25):
- Updated addon for The War Within build version 110105. (Nightfall)

## Version 1.08 (2025-06-18):
- Updated addon for The War Within build version 110107. (Legacy of Arathor)

## Version 1.09 (2025-06-29):
- Added support for Classic and Cataclysm Classic.

## Version 1.10 (2025-07-23):
- Added support for Mists of Pandaria Classic.

## Version 1.11 (2025-08-29):
- Updated addon for The War Within build version 110205. (Ghosts of K'aresh)

## Version 1.12 (2025-09-23):
- Fixed TOC version number -> 110205 to 110200
- Splitted TOC in three files -> Retail - MoP - Classic
- Use local references for global functions to slightly improve performance.
- Use frame:SetScript inline for clarity.
- Add local to the frame variable for best practice.

## Version 1.13 (2025-12-03):
- Updated addon for The War Within build version 110207. (The Warning)

## Version 1.14 (2026-02-20):
- Updated addon for Midnight build version 120001.

## Version 1.15 (2026-04-02):
- Simplified the login event handler.
- Unregister the login event after the setting is applied.
- Updated the README to remove incorrect minimap button instructions.
- Synced the addon version number across Retail, Classic Era, and MoP Classic TOC files.

## Version 1.16 (2026-04-22):
- Updated addon for Midnight build version 120005.

## Version 1.17 (2026-06-17):
- Updated addon for Midnight build version 120007.

## Version 1.18 (2026-08-12):
- Updated addon for Midnight build version 120100.

## Version 1.19 (2026-10-08):
- Added WoW Forever Beta support for interface 16001 with a Camelot TOC and base TOC fallback.
- Prefer the C_CVar API when available, retaining the global API fallback for other clients.
- Documented WoW Forever Beta installation and in-game verification.

## Version 1.20 (2026-10-15):
- Updated the Retail TOC interface to 120105 for patch 12.1.5.
- Synced the addon version across all four TOC files.

## Version 1.21 (2026-10-23):
- Only print the auto loot success message after confirming that the setting is enabled.
- Synced the addon version across all four TOC files.
