# FishSol Aura Detector

An AutoHotkey v1.1 idle monitor designed to integrate with FishSol. It reads Roblox client logs and reports newly equipped auras and biome changes without PixelSearch, PixelGetColor, ImageSearch, OCR, screenshots, templates, or screen coordinates.

FishSol is a separate project and is not included here. This project is not affiliated with or endorsed by FishSol or its contributors.

## Requirements

- Windows
- AutoHotkey v1.1
- FishSol v1.9.8-1
- Roblox desktop client

Version 1.1.0 was developed and tested with FishSol v1.9.8-1 and AutoHotkey v1.1.37.02.

## Installation

1. Obtain FishSol v1.9.8-1 from the [official FishSol repository](https://github.com/ivelchampion249/FishSol-Macro/tree/v1.9.8-1).
2. Copy `AuraDetector.ahk` into FishSol's `plugins` directory.
3. Open your local FishSol main `.ahk` file and find the line that creates the tab control with `vMainTabs`. Add this immediately after it:

   ```ahk
   AuraDetector_RegisterFishSolTab()
   ```

4. Add this include near the end of the same file, after FishSol's auto-execute section has returned:

   ```ahk
   #Include *i %A_ScriptDir%\plugins\AuraDetector.ahk
   ```

Keep the include after FishSol's auto-execute section. The plugin contains a GUI event label, so including it before FishSol finishes startup can end the auto-execute flow early in AutoHotkey v1.1.

These edits are made locally by the user. This repository does not distribute FishSol or a modified FishSol file.

## Usage

1. Start FishSol normally.
2. Open the **Aura Detector** tab.
3. Enable **Idle Mode**.
4. Start the Roblox desktop client.
5. Newly equipped auras and biome changes will appear automatically.

If FishSol has a valid Discord webhook configured in its Webhook tab, each newly detected aura and biome change is also sent to that webhook. Idle Mode does not start fishing, selling, pathing, clicking, or keyboard automation.

## How it works

The detector watches newly appended data in `%LOCALAPPDATA%\Roblox\logs`. Equipped-aura state entries provide aura names, while BloxstrapRPC `largeImage.hoverText` values provide biome names. It starts at the end of the current log, tracks its read offset, preserves split lines between polls, and switches automatically when Roblox creates a new log.

## Features

- Aura-name detection from Roblox client logs
- Biome-name detection from Roblox BloxstrapRPC log events
- No visual, pixel, image, screenshot, or OCR detection
- Incremental reads instead of repeatedly scanning the entire log
- Automatic log rotation and truncation handling
- Partial-line preservation
- Duplicate suppression while preserving changes such as `A -> B -> A`
- FishSol GUI tab registration
- Idle monitoring without starting FishSol's fishing workflow
- Aura and biome Discord notifications through FishSol's configured webhook URL

Rarity data is not included because the catalog used during development was excluded pending clearer redistribution provenance. Aura-name detection does not depend on that catalog.

## Compatibility

This project requires AutoHotkey v1.1. It does not support AutoHotkey v2 syntax.

## Credits and attribution

- Designed for interoperability with [FishSol](https://github.com/ivelchampion249/FishSol-Macro). FishSol is licensed and distributed separately by its contributors.
- The log-based detection approach was investigated with reference to [Noteab-Macro](https://github.com/NotWindyZ/Noteab-Macro) and [Coteab](https://github.com/xVapure/Noteab-Macro).

`AuraDetector.ahk` is an independently written AHK implementation. No FishSol source, FishSol assets, Noteab/Coteab source, or Noteab/Coteab aura catalog is included.

## License

The files in this repository are licensed under the MIT License. See [LICENSE](LICENSE) and [NOTICE](NOTICE).
