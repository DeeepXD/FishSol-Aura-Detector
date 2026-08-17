# Changelog

## v1.1.0 - 2026-08-17

### Added

- Idle Mode for background aura and biome monitoring without fishing automation.
- Independent biome detection from Roblox BloxstrapRPC log events.
- Current-biome display, biome callbacks, and biome webhook notifications.

### Changed

- The detector tab now presents the monitor as Idle Mode.
- Aura and biome events share the incremental Roblox log reader.

### Fixed

- Biome changes receive the same duplicate suppression as aura changes.
- Biome monitoring continues across Roblox log rotation and truncation.

## v1.0.0 - 2026-08-17

### Added

- Initial standalone AutoHotkey v1.1 release.
- Incremental Roblox log monitoring and equipped-aura parsing.
- Log rotation, truncation, partial-line, and duplicate handling.
- FishSol GUI tab registration and Discord webhook notifications.

### Excluded

- Rarity catalog data, pending clearer redistribution provenance.
