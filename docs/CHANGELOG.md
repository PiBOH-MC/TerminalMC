# Changelog

All notable changes to TerminalMC are documented in this file.

The format follows Keep a Changelog and the project follows Semantic Versioning.

## [Unreleased]

### Added

- Future changes will be documented here.

## [0.1.32-alpha] - 2026-07-16

### Changed

- Root English README renamed from `README.en.md` to standard `README.md`.
- `README.it.md` now links back to `README.md`.
- Startup copy logic now copies root `README.md` to `docs/README.en.md` when the docs copy is missing.

## [0.1.31-alpha] - 2026-07-16

### Fixed

- Player collision height is now exactly 2 blocks.
- Player eye height adjusted to `1.62` blocks while keeping the physical body height at `2.0` blocks.
- Building collision checks now use a proper two-block player AABB and no longer treat edge contact as a third occupied block.

## [0.1.30-alpha] - 2026-07-16

### Changed

- Root README files are explicitly linked to each other:
  - `README.en.md` links to `README.it.md`;
  - `README.it.md` links to `README.en.md`.
- Synced the linked README files into `docs/`.

## [0.1.29-alpha] - 2026-07-16

### Changed

- Localized launcher, utility-script, mouse-test, log-viewer, and startup dependency messages according to the selected launcher language.
- Localized the experimental mouse pre-menu.

### Fixed

- The world-border warning now also appears when the player gets close to the world edge, not only when attempting to cross beyond it.

## [0.1.28-alpha] - 2026-07-16

### Changed

- Replaced the middle dot in pre-menu launcher titles with a hyphen: `TerminalMC Launcher - vX.Y.Z`.

## [0.1.27-alpha] - 2026-07-16

### Changed

- Removed the unwanted renderer tagline and its Italian equivalent from all project files.

## [0.1.26-alpha] - 2026-07-16

### Added

- Added root `README.en.md` and `README.it.md`.
- `start_game.bat` now copies root README files into `docs/` on launch if they are missing there.
- Documentation menu now includes localized README files.

## [0.1.25-alpha] - 2026-07-16

### Added

- Pause menu now includes separate `Save and exit` and `Exit without saving` options.
- Terminal/window title now displays the current FPS during gameplay.

### Changed

- Renderer now uses adaptive horizontal sampling at very large terminal resolutions to improve smoothness when the terminal zoom is reduced.
- Mouse test now keeps the ESC/Q exit instruction fixed at the top and avoids native-move log flooding.
- Mouse test disables SGR any-motion mode to avoid hiding keyboard input behind mouse-event floods.

### Fixed

- Mouse test can now be closed with `ESC` or `Q` more reliably.

## [0.1.24-alpha] - 2026-07-16

### Changed

- English localized documentation files now use English names:
  - `INSTRUCTIONS.en.md`;
  - `SAVES.en.md`.
- Italian localized structure document now uses an Italian name:
  - `STRUTTURA.it.md`.
- Documentation menu updated to display localized filenames according to the selected launcher language.

## [0.1.23-alpha] - 2026-07-16

### Changed

- Documentation menu now shows localized documents for the current launcher language.
- English launcher language opens `.en.md` documents.
- Non-English launcher language opens the available localized documents silently, without warning the user.
- English-only documents `CHANGELOG.md` and `arenaai.md` remain listed normally.

## [0.1.22-alpha] - 2026-07-16

### Changed

- Removed repeated save/log helper text from the internal game menu.
- Removed the subtitle `` from the internal game menu.

### Fixed

- Autosave interval is now persisted inside the world save file as `autosave_minutes`.
- Loading an existing world restores its saved autosave interval.

## [0.1.21-alpha] - 2026-07-16

### Changed

- Documentation is now localized with explicit suffixes:
  - `*.en.md` for English;
  - `*.it.md` for Italian.
- `CHANGELOG.md` and `arenaai.md` remain English-only.
- Updated the documentation menu to open both English and Italian documents.

## [0.1.20-alpha] - 2026-07-16

### Changed

- The launcher title now displays the version as `TerminalMC Launcher - vX.Y.Z`.
- The launcher version is read from `scripts/version`, with fallback `v0.0.0-UNKNOWN`.
- Removed verbose `Project root` and `Action log` lines from the launcher.
- Language switch labels intentionally use the opposite language.
- Renamed the experimental entry to `Pre-menu mouse mode`.

### Fixed

- Mouse test now exits explicitly with `ESC`.

## [0.1.19-alpha] - 2026-07-16

### Fixed

- World loading now scans compatible save locations:
  - `worlds/`;
  - `scripts/worlds/`;
  - current working directory `worlds/`.
- The world selector now uses the actual discovered save path.
- Added diagnostic logging for save discovery.

## [0.1.18-alpha] - 2026-07-16

### Changed

- Changelog order changed to newest-first.
- Launcher labels updated:
  - `Start in Alacritty (recommended)`;
  - `Open documentation menu`.

## [0.1.17-alpha] - 2026-07-16

### Changed

- Launcher is bilingual, English by default and Italian selectable.
- Added language switch action logging.

## [0.1.16-alpha] - 2026-07-16

### Added

- In-game pause menu opened with `ESC`.
- Pause menu options: continue, autosave interval, exit game.

### Changed

- Author updated to `PiBOH`.
- Author website updated to `https://piboh.github.io/`.

## [0.1.15-alpha] - 2026-07-16

### Fixed

- Fixed crash caused by `MainMenu.autosave_minutes` initialization order.

### Added

- Added log viewer menu.

## [0.1.14-alpha] - 2026-07-16

### Changed

- Restored `main.py`, `mouse_test.py`, and `requirements.txt` to the project root.

## [0.1.13-alpha] - 2026-07-16

### Fixed

- Restored stable batch launcher as default pre-menu.

## [0.1.12-alpha] - 2026-07-16

### Changed

- Moved `requirements.txt` back to the project root.

## [0.1.11-alpha] - 2026-07-16

### Added

- Added exit option to the documentation menu.

## [0.1.10-alpha] - 2026-07-16

### Changed

- Added `deps/` for local binaries such as `alacritty.exe`.

## [0.1.9-alpha] - 2026-07-16

### Added

- World-border warning.
- Saving status messages.
- Autosave interval options.
- Wider Alacritty launch configuration.

## [0.1.8-alpha] - 2026-07-16

### Added

- Central action log.
- Pre-menu action logging.
- Internal menu and gameplay action logging.

### Fixed

- Reduced mouse event flood by disabling SGR any-motion mode.

## [0.1.7-alpha] - 2026-07-16

### Fixed

- TUI stdout is no longer redirected to log files.
- Logs now include timestamps.

## [0.1.6-alpha] - 2026-07-16

### Added

- `start_game.bat` pre-launcher.
- `scripts/`, `docs/`, `log/`, and `deps/` organization.
- Version file `scripts/version`.

## [0.1.5-alpha] - 2026-07-16

### Fixed

- Improved mouse sequence handling.
- Added mouse diagnostic tool.

## [0.1.4-alpha] - 2026-07-16

### Fixed

- Fixed ambiguous Windows launcher behavior.

## [0.1.3-alpha] - 2026-07-16

### Added

- Bilingual in-game UI.
- Named world creation.
- Save selector.
- Mouse support attempts.
- Improved renderer shading.

## [0.1.2-alpha] - 2026-07-16

### Added

- Main menu.
- Save/load system.
- Dependency uninstall scripts.

## [0.1.1-alpha] - 2026-07-16

### Fixed

- Fixed upside-down camera basis.

## [0.1.0-alpha] - 2026-07-16

### Added

- Terminal setup with `blessed`.
- Async 60 FPS game loop.
- HUD with FPS, coordinates, hotbar, and crosshair.
- Procedural voxel terrain.
- TrueColor block rendering.
- 3D voxel raycasting.
- First-person movement, jumping, and gravity.
- Mining, building, and hotbar.
