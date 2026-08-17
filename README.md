<p align="center">
  <img src="assets/banner.png" alt="FishSol Aura Detector" width="100%">
</p>

# FishSol Aura Detector

**Aura & biome monitoring without the fishing loop.**

An AutoHotkey v1.1 plugin for FishSol that monitors Roblox client logs for aura and biome changes. Run it in Idle Mode to keep monitoring and Discord notifications active without starting the fishing loop.

[![Version](https://img.shields.io/github/v/tag/DeeepXD/FishSol-Aura-Detector?label=version&sort=semver)](https://github.com/DeeepXD/FishSol-Aura-Detector/releases)
![AutoHotkey v1.1](https://img.shields.io/badge/AutoHotkey-v1.1-334455)
![Windows](https://img.shields.io/badge/platform-Windows-0078D6?logo=windows&logoColor=white)
[![MIT License](https://img.shields.io/github/license/DeeepXD/FishSol-Aura-Detector)](LICENSE)

## Features

- Aura detection
- Biome detection
- Idle Mode
- Discord webhook notifications
- Incremental Roblox log monitoring
- Automatic log rotation handling
- Duplicate suppression
- AutoHotkey v1.1 compatibility

Aura and biome detection are completely log based. No PixelSearch, OCR, or image matching is used.

## Installation

Tested with **FishSol v1.9.8-1** and **AutoHotkey v1.1.37.02**.

1. Download [AuraDetector.ahk](https://raw.githubusercontent.com/DeeepXD/FishSol-Aura-Detector/main/AuraDetector.ahk).
2. Put it in FishSol's `plugins` folder.
3. In your FishSol main `.ahk` file, add this immediately after the tab control created with `vMainTabs`:

   ```ahk
   AuraDetector_RegisterFishSolTab()
   ```

4. Add this include near the end of the same file, after FishSol's auto-execute section:

   ```ahk
   #Include *i %A_ScriptDir%\plugins\AuraDetector.ahk
   ```

5. Launch FishSol normally.

> Keep the include after the auto-execute section.

## Usage

```text
Launch FishSol
→ Open Aura Detector
→ Enable Idle Mode
→ Leave Roblox running
```

Aura and biome changes will appear automatically.

## Idle Mode

Idle Mode monitors aura and biome changes without starting:

- Fishing
- Selling
- Pathing
- Mouse or keyboard automation

Webhook monitoring remains active.

## How it works

The plugin reads Roblox client logs from `%LOCALAPPDATA%\Roblox\logs`. It watches equipped-aura state entries and BloxstrapRPC biome events, then updates the Aura Detector tab and sends webhook notifications when configured.

## Troubleshooting

| Issue | Check |
| --- | --- |
| Aura Detector tab does not appear | Confirm both the `AuraDetector_RegisterFishSolTab()` call and the include were added. |
| Status stays on “Waiting for Roblox log” | Start the Roblox desktop client and confirm `%LOCALAPPDATA%\Roblox\logs` exists. |
| No Discord notification | Confirm the webhook is configured in FishSol's Webhook tab and test it there first. |

## Credits

Built as an independent plugin for FishSol. The log-based detection approach was inspired by research into Noteab/Coteab. No FishSol, Noteab, or Coteab source code or assets are included.

## License

MIT License. See [LICENSE](LICENSE) and [NOTICE](NOTICE) for details.
