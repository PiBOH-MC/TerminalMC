# TerminalMC Saves

## Save location

World progress is saved in:

```text
worlds/<world_name>.json
```

## When the game saves

- When exiting the game.
- Manually with `P` or `F5`.
- Automatically if autosave is enabled.

## Autosave intervals

Autosave can be configured from the internal main menu or from the pause menu:

```text
disabled -> 10 min -> 20 min -> 30 min -> disabled
```

You can also press `O` during gameplay to cycle the autosave interval.

## What is saved

- All voxel blocks, including mined and placed blocks.
- Player position.
- Camera yaw/pitch.
- Selected hotbar slot.
- World name and save metadata.

## Loading worlds

The load menu scans:

```text
worlds/
scripts/worlds/
<current directory>/worlds/
```

The world selector shows the relative file path for each save.
