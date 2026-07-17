# TerminalMC Instructions

## Quick start

From the project root run:

```bat
start_game.bat
```

The launcher is bilingual. English is the default language. Use option `9. Cambia lingua in italiano` to switch to Italian.

## Launcher options

```text
1. Start in Alacritty (recommended)
2. Start in current console
3. Install/Update dependencies
4. Uninstall dependencies
5. Open documentation menu
6. Mouse test
7. View logs
8. Pre-menu mouse mode (experimental)
9. Cambia lingua in italiano
10. Exit
```

## Game controls

```text
W/A/S/D        Move
Arrow keys     Camera yaw/pitch
Mouse move     Camera look, if native mouse is available
Left click/E   Mine targeted block
Right click/Q  Place selected block
Space          Jump
1-5            Select hotbar block
P or F5        Manual save
O              Cycle autosave interval
ESC            Pause menu
CTRL+C         Emergency exit
```

## Pause menu

Press `ESC` during gameplay. The pause menu contains:

```text
Continue game
Autosave: disabled / every 10 / 20 / 30 min
Exit game
```

## Saves

Worlds are saved as JSON files in:

```text
worlds/<world_name>.json
```

The game also scans legacy save locations such as `scripts/worlds/`.

## Logs

Logs are stored in:

```text
log/
```

The most useful diagnostic file is:

```text
log/actions_<timestamp>.log
```

## Autosave persistence

The autosave interval is stored in the world save file as `autosave_minutes`. When you load a world, TerminalMC restores the interval saved with that world.

The internal menu no longer repeats the save path/log path helper text on every screen.

## Localized documentation menu

The documentation menu now follows the launcher language.

- English launcher: shows `.en.md` documents.
- Non-English launcher: shows the available localized documents without warning prompts.
- `CHANGELOG.md` and `arenaai.md` remain English-only and are shown as regular files.

## Pause menu exit options

The pause menu now has separate exit actions:

```text
Save and exit
Exit without saving
```

The terminal/window title shows the current FPS while the game is running. At very large terminal resolutions the renderer uses adaptive sampling to stay smoother.

Mouse test can be closed with `ESC` or `Q`.

## Localized system messages

Launcher scripts, utility menus, mouse diagnostics, and startup error messages now follow the selected launcher language.

The world-edge warning is shown when you get close to the generated world border or try to cross it.

## Player height

The player collision body is exactly 2 blocks tall. The camera/eye height is `1.62` blocks above the feet.
