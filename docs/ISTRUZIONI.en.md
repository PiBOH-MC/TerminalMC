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
