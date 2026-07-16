# arenaai.md — Development Guidelines for TerminalMC

This file serves as the canonical guide for any AI agent (Arena.ai, Claude, or others) working on TerminalMC.

## Quick Commands

### Run the game
```bash
python minecraft_terminal.py
```

### Syntax check (no execution)
```bash
python -m py_compile minecraft_terminal.py
```

### Run with Python 3 explicitly
```bash
python3 minecraft_terminal.py
```

## Core Architectural Rules

1. **Zero External Dependencies**  
   The project **must** remain 100% standard library only.  
   Never import: `numpy`, `pygame`, `curses`, `rich`, `textual`, `colorama`, etc.  
   Only allowed: `math`, `sys`, `time`, `os`, `select`, `termios`, `tty`, `msvcrt`.

2. **Cross-Platform Input & Terminal Compatibility**  
   Input handling must continue to work on both:
   - Windows (`msvcrt`)
   - Unix/Linux/macOS (`termios` + `select`)
   
   Always preserve the existing `IS_WINDOWS` detection and `get_key()` implementation.

3. **Zero Flickering Policy**  
   **Never** use:
   - `os.system('clear')`
   - `os.system('cls')`
   - `print("\033[2J")`
   - Any other screen-clearing escape sequences
   
   The only allowed redraw mechanism is:
   ```python
   frame = '\033[H' + full_screen_buffer + '\n'
   sys.stdout.write(frame)
   sys.stdout.flush()
   ```

## Code Style Requirements

- Keep the entire game inside a **single file** (`minecraft_terminal.py`).
- Maintain the exact screen size constants (`SCREEN_WIDTH = 100`, `SCREEN_HEIGHT = 32`).
- Do not introduce threading unless absolutely necessary.
- All rendering logic must remain inside the `render()` function.
- Keep the global `map_data`, `player_x`, `player_y`, `player_angle` for simplicity.

## Future Extension Ideas (Prioritized)

### Short-term
- **Better collision** — proper radius-based player collision and wall sliding.
- **Block types** — add more block types (stone, dirt, glass) with different shade palettes.
- **Mini-map** — small 2D overhead map in corner of screen.
- **Look up/down** — allow vertical camera movement (changes wall top/bottom).

### Medium-term
- **Procedural map generation** — simple noise-based or cellular automata map generator.
- **Multiple levels / floors** — basic 2-layer map system.
- **Day / Night cycle** — time-based lighting (dimmer shades at night).
- **Torch / light sources** — dynamic lighting around placed blocks.

### Long-term / Advanced
- **Inventory system** — collect different block types when breaking.
- **Sound** — optional simple beeps using `print('\a')` or cross-platform audio.
- **Save / Load** — serialize map and player position.
- **Multiplayer** — basic networked version (still pure stdlib, using `socket`).
- **Texture mapping** — ASCII "textures" using different character patterns per block type.
- **Performance modes** — optional lower/higher resolution modes.

## Testing Checklist (for agents)

Before submitting changes:
- [ ] Game runs without errors on both Windows and Unix
- [ ] No external imports added
- [ ] No `clear` / `cls` commands used
- [ ] `\033[H` is the only screen manipulation used
- [ ] Input still works (WASD + arrows + Space + Q)
- [ ] Player cannot walk through walls
- [ ] Space interaction works (break + place)

## Important Notes

- The current implementation prioritizes **smoothness** and **clarity** over realism.
- The raycasting is intentionally simple and tuned for terminal character cells.
- Always keep the game runnable in one command (`python minecraft_terminal.py`).
- This project is meant to demonstrate that impressive 3D can be done with **pure Python + clever terminal control**.

Last updated: 2026-07-15
