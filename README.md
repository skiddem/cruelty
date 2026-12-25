# CRUELTY - YES I MADE IT WITH AI! ( FULLY )

CRUELTY is a ** opensource ** mod menu for **CRUEL**. It runs inside the game, shows the items and enemies through walls, adds aim support, and lets you change player stats from a clean in-game menu.

It works by patching a **copy** of `Cruel.pck`. Your original game files are never touched, so you can always play normal CRUEL again by starting it from Steam.

![CRUELTY menu](https://files.catbox.moe/q737r2.png)

## Quick start
(  Since im a skid, and i dont know how to bypass the github file size upload thingy, i have to give yall a external download URL :(   )
1. go on https://buzzheavier.com/rpfvoicxmr3t (yes its opensource)
2. Unzip it somewhere safe, like your Desktop.
3. Double-click `launch_cruelty.bat`.
4. When CRUEL opens, press **INSERT** to toggle the menu.

The ZIP already includes `build\CRUELTY.pck`.

That's it. The batch file starts `Cruel.exe` with `build\CRUELTY.pck` and leaves your Steam install alone.

### If the game is in a different folder ( what dont i think ) 

By default the launcher looks in `C:\Program Files (x86)\Steam\steamapps\common\CRUEL`. If CRUEL is installed somewhere else, open a Command Prompt in the CRUELTY folder and run:

```bat
set CRUEL_DIR=D:\Games\CRUEL
launch_cruelty.bat
```

Or edit the `CRUEL_DIR` line at the top of `launch_cruelty.bat`.

### Launch without the batch file

```bat
"C:\Program Files (x86)\Steam\steamapps\common\CRUEL\Cruel.exe" --main-pack "C:\path\to\CRUELTY\build\CRUELTY.pck"
```

### Go back to normal

Close the game and start CRUEL from Steam as usual. Nothing in the Steam folder was changed.

## Controls

| Key | Action |
| --- | --- |
| `INSERT` | Open or close the menu |
| `F2` | Toggle ESP on or off |
| `F3` | Toggle Aimbot on or off |
| `TAB` | Next tab |
| `1` to `5` | Jump to a tab |
| `ESC` | Cancel keybind capture or close the menu |

All keybinds can be changed in **Settings -> Keybinds**.

## What's inside

![CRUELTY visuals](https://files.catbox.moe/x94sna.png)

### Aimbot

- **Aimbot** tab: aim assist, auto fire, visible-only filter, ghosts, hitbox picker, target priority, aim curve, smoothness, range, FOV circle, movement prediction, hit chance and fire delay.
- **Triggerbot** tab: automatic firing when a target is in your fire angle, with adjustable delay, hitbox and range.

### Visuals

- **Entities** tab: master ESP switch, enemies, ghosts, pickups, bounding boxes, health bars, names, distances, tracers, type colors, range and smoothing.
- **World** tab: box style, color theme, opacity and the on-screen FOV circle.

### Misc

- **Assists** tab: God mode, infinite ammo, rapid fire.
- **Exploits** tab: instant reload, super jump, move speed, damage multiplier, freeze enemies, unlock weapons, infinite cans, unlock all achievements, max stats and skip level.

### Configs

- **Profiles** tab: save or reload settings under `default`, `legit`, `rage` or `visuals`.
- **Achievements** tab: live achievement overview and quick unlock buttons.

### Settings

- **Menu** tab: keybinds panel, bottom dock, watermark, animations, accent color, backdrop dim and menu scale.
- **Keybinds** tab: click any keybind and press a new key.

### FOR YOU! / EXTRAS

- if you enabled "unlock all weapons", you change with 1-3 through weapons

Your settings are saved to `%APPDATA%\Godot\app_userdata\CRUEL\cruelty.cfg`.

![CRUELTY settings](https://files.catbox.moe/c9pp1t.png)

## Files

| Path | What it does |
| --- | --- |
| `launch_cruelty.bat` | Starts CRUEL with CRUELTY loaded |
| `build\CRUELTY.pck` | Patched game pack used by the launcher |
| `src\cruelty.gd` | Menu, overlay and stat logic |

See [OFFSETS.md](OFFSETS.md) for the current build numbers. ( idk ai´s idea ) 

## Credits

- **Opencode** : making the base
- **Rea** : dumping/finding the offsets
- **antigravity/Gemini Helium/Hydrogen** : remaking the gui from some screenshot
- **[Me](https://github.com/skiddem)** : For making the prompts
