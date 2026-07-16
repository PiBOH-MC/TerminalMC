# Changelog

All notable changes to TerminalMC are documented in this file.

The format follows Keep a Changelog and the project follows Semantic Versioning.

## [Unreleased]

### Added

- Future changes will be documented here.

## [0.1.21-alpha] - 2026-07-16

### Changed

- Documentation is now localized with explicit suffixes:
  - `*.en.md` for English;
  - `*.it.md` for Italian.
- `CHANGELOG.md` and `arenaai.md` remain English-only.
- Updated the documentation menu to open both English and Italian documents.

## [0.1.20-alpha] - 2026-07-16

### Changed

- The launcher title now displays the version as `TerminalMC Launcher · vX.Y.Z`.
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
