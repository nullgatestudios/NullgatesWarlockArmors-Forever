# Nullgate's Warlock Armors - Forever

> **Status: beta** (1.0.0-beta.1). Looking for warlocks to test it. See [CHANGELOG.md](CHANGELOG.md).

**Nullgate's Warlock Armors** is a warlock addon for **World of Warcraft: Forever**. It keeps your armor up and shares Unending Breath and Detect Invisibility between every warlock running it. It's also a module of [Nullgate's Buffs](https://github.com/nullgatestudios/NullgatesBuffs-Forever).

## How It Works

1. **Data:** `tools/generate_buff_data.py` reads every rank, level and duration from the newest Forever build on wago.tools (product `wowf`) into `Data/Buffs.lua`: the group buffs and the armors (Fel Armor, new in Forever; Demon Armor; Demon Skin).
2. **Engine (`Engine.lua`, pure):** slots are the party or each raid group. For every buff, the warlocks who know it and switched it on share the slots, rotated by name, so every copy computes the same plan from the same hello messages (prefix `NGArmor`).
3. **Plan (`Plan.lua`):** a party row per member (your most urgent buff for them); a raid row per group, cast on whoever in it needs a buff most. A rank reaches targets up to 10 levels below the level it's learned at. Your armor: the one picked in the settings, else the best you know.
4. **Bar, smart macro, plan window, settings and `/narmor check`** use the shared toolkit `NullgateBuffKit.lua` (see the suite's AI_GUIDE.md).

## Slash Commands

| Command | Action |
| :--- | :--- |
| `/narmor` | Show or hide the buff plan. |
| `/narmor announce` | Post the plan to group chat. |
| `/narmor config` | Open the settings. |
| `/narmor lock` / `unlock` | Lock or unlock the bar. |
| `/narmor reset` | Reset the bar's position. |
| `/narmor macro` | Make the smart buff macro. |
| `/narmor check` | Self test and bug report window. |

## Tests

```
lua tests/run.lua      # data, ranks, levels, sharing, messages
lua tests/smoke.lua    # the whole addon with stand-in game API (Buffs runs it against its module too)
lua tests/locales.lua  # every string in all 10 languages
```

`package.ps1` runs them and builds the zip.
