# CRUELTY build reference

Current numbers for the CRUELTY pack. Game: **CRUEL** (Steam AppID `2689470`), Godot `4.5.1.stable`.

| Item | Value |
| --- | --- |
| Original pack | `Cruel.pck`, `318,133,396` bytes, SHA-256 `1a76da30e18e2d3b3ec522b9a52b18acd3331d296a8e9700a7fa8af56ce56195` |
| Patched pack | `build\CRUELTY.pck`, `318,298,916` bytes, SHA-256 `d5c8464252db0bd036e84d938d7a0d4e81755a54c5899c9b2b02ad97cd9203a7` |
| Entry count | `5,731` in both packs |
| Entry replaced | `res://scripts/achievement_tracker.gdc` |
| Replaced entry size | `3,046` -> `119,408` bytes |
| Replaced entry MD5 | `9635ba089c6635bbe29c55631d0a1fc2` -> `6a0665b5faa6b3f1466df1f5875b4e1b` |
| Source compiled | `src\cruelty.gd`, `143,670` bytes |
| Bytecode version | `4.5.0-stable` |

## What changed

- Only `scripts/achievement_tracker.gdc` has different content. Its `.remap` entry and all other 5,729 entries keep their exact sizes and MD5 checksums.
- Everything uses CRUELTY branding: config files are `user://cruelty.cfg` and `user://cruelty_<profile>.cfg`; nodes are `CRUELTY_Layer`, `CRUELTY_Overlay`, `CRUELTY_Menu`; ready toast says `CRUELTY ready`.
- The `AchievementTracker` autoload API and the five-tab menu are unchanged.

## Pack layout

`Cruel.pck` is a Godot PCK v3 archive (`GDPC`). The patched pack reports file base `128` and directory offset `317,708,576` (`0x12efd920`), with the replacement script data at offset `128`.

## Build

`build\CRUELTY.pck` was compiled from `src\cruelty.gd` with GDRE Tools and patched over the original `Cruel.pck`. The original `Cruel.pck` and `Cruel.exe` are never modified.
