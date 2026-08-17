<p align="center">
  <img src="assets/banner.png" alt="Abstract cyan and violet log-event streams" width="100%">
</p>

<h1 align="center">FishSol Aura Detector</h1>

<p align="center"><strong>Standalone aura &amp; biome monitoring for FishSol</strong></p>

<p align="center">
  <a href="https://github.com/DeeepXD/FishSol-Aura-Detector/releases"><img src="https://img.shields.io/github/v/tag/DeeepXD/FishSol-Aura-Detector?label=version&amp;sort=semver" alt="Version"></a>
  <img src="https://img.shields.io/badge/AutoHotkey-v1.1-334455" alt="AutoHotkey v1.1">
  <img src="https://img.shields.io/badge/platform-Windows-0078D6?logo=windows&amp;logoColor=white" alt="Windows">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/DeeepXD/FishSol-Aura-Detector" alt="MIT License"></a>
</p>

A lightweight AutoHotkey v1.1 plugin that monitors Roblox client logs for aura and biome changes — without requiring FishSol's fishing automation to be running.

Aura and biome detection are completely log based. No PixelSearch, ImageSearch, OCR, screenshots, templates, or screen coordinates are used.

## Preview

The banner is an original project asset. For a screenshot-based release page, capture these four non-sensitive views:

- The **Aura Detector** tab with Idle Mode enabled
- A newly detected aura name
- A newly detected biome name
- A Discord webhook notification with private values hidden

Do not include webhook URLs, private-server links, account details, or local paths in screenshots.

## Features

| Area | Included |
| --- | --- |
| Detection | Aura state and BloxstrapRPC biome events from Roblox client logs |
| Idle Mode | Monitoring stays active without fishing, selling, pathing, clicking, or keyboard automation |
| Reliability | Incremental reads, partial-line preservation, duplicate suppression, log rotation, and truncation handling |
| Integration | FishSol GUI tab registration and Discord webhook notifications |
| Compatibility | Windows and AutoHotkey v1.1; no visual or image-matching detection |

## Why this exists

FishSol already includes monitoring functionality through its plugins. This project provides an independent, lightweight option focused on reliable aura and biome monitoring while remaining separate from the fishing loop.

## How it works

```text
Roblox desktop client
        |
        v
%LOCALAPPDATA%\Roblox\logs
        |
        v
Incremental log reader
   |                    |
   v                    v
Aura state parser   BloxstrapRPC biome parser
   |                    |
   +---------+----------+
             v
      Aura Detector tab / Discord webhook
```

The detector begins at the end of the active log, then processes only appended data. It automatically follows a newer Roblox log and retains partial lines until they are complete.

## Downloads

- [GitHub Releases](https://github.com/DeeepXD/FishSol-Aura-Detector/releases) — use a versioned release when one is available.
- [AuraDetector.ahk](https://raw.githubusercontent.com/DeeepXD/FishSol-Aura-Detector/main/AuraDetector.ahk) — download the single plugin file directly.
- Clone the repository if you want the full source, license, and changelog.

## Installation

Tested with **FishSol v1.9.8-1** and **AutoHotkey v1.1.37.02**.

1. Obtain FishSol v1.9.8-1 from the [official repository](https://github.com/ivelchampion249/FishSol-Macro/tree/v1.9.8-1).
2. Download `AuraDetector.ahk` and copy it to FishSol's `plugins` directory.
3. In your local FishSol main `.ahk` file, find the tab control created with `vMainTabs`. Add this immediately after it:

   ```ahk
   AuraDetector_RegisterFishSolTab()
   ```

4. Add this include near the end of the same file, after FishSol's auto-execute section:

   ```ahk
   #Include *i %A_ScriptDir%\plugins\AuraDetector.ahk
   ```

5. Start your usual FishSol main script. Do not replace your FishSol installation.

Keep the include after FishSol's auto-execute section. The plugin has a GUI event label, so including it during startup can end AutoHotkey v1.1's auto-execute flow early.

## Usage

```text
Launch FishSol
  → Open Aura Detector
  → Enable Idle Mode
  → Leave Roblox running
  → Aura and biome changes are detected automatically
```

## Idle Mode

Idle Mode starts only the log monitor. FishSol fishing does not need to be running, and the plugin does not start:

- Clicking or keyboard automation
- Fishing
- Selling
- Pathing

Aura monitoring, biome monitoring, and webhook notifications remain active while Roblox stays open in the background.

## Webhook notifications

When FishSol has a valid Discord webhook configured in its Webhook tab, the plugin sends an original notification for each newly detected aura and biome change. Webhook values are read from the user's local FishSol settings and are not stored in this repository.

## Compatibility

- Windows
- AutoHotkey v1.1
- FishSol v1.9.8-1
- Roblox desktop client

AutoHotkey v2 is not supported.

## Troubleshooting

| Issue | Check |
| --- | --- |
| Aura Detector tab does not appear | Confirm both the `AuraDetector_RegisterFishSolTab()` call and the include were added to your own FishSol script. |
| Status stays on “Waiting for Roblox log” | Start the Roblox desktop client and confirm `%LOCALAPPDATA%\Roblox\logs` exists. |
| No Discord notification | Confirm the webhook is configured in FishSol's Webhook tab and test it there first. |

## Credits

- Designed for interoperability with [FishSol](https://github.com/ivelchampion249/FishSol-Macro), which is licensed and distributed separately by its contributors.
- The log-based detection approach was investigated with reference to [Noteab-Macro](https://github.com/NotWindyZ/Noteab-Macro) and [Coteab](https://github.com/xVapure/Noteab-Macro).

`AuraDetector.ahk` is independently written. No FishSol source or assets, Noteab/Coteab source, or aura catalog data is included.

## License

This repository is licensed under the [MIT License](LICENSE). See [NOTICE](NOTICE) for provenance details.
