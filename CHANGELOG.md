# Changelog - Nullgate's Warlock Armors (Forever)

All notable changes to **Nullgate's Warlock Armors - Forever** are documented below.

## [1.0.0-beta.2] - 2026-11-27

### New

- **The smart macro puts on your armor.** When your armor is missing or has less than a minute left, the macro casts it on you. A friendly target still comes first; your group's Top Up comes after your armor.

## [1.0.0-beta.1] - 2026-11-27: First Beta

The first test version, looking for warlocks to try it out. Everything below is built and tested outside the game, but not yet on a real warlock, so please report anything that doesn't work.

### New

- **Your armor:** a button when it's missing or running out: the best one you know (Forever's new Fel Armor, then Demon Armor, then Demon Skin), or the one you pick in the settings.
- **Unending Breath and Detect Invisibility** kept up on your group at the highest rank each player can take. Buffs a player is too low for are skipped.
- **Shared between warlocks:** every warlock running the addon works out the same plan. In a party each buff goes to one warlock; in a raid the groups are split between warlocks.
- **Party frames:** a row per party member, or per raid group, with the time left. Click to cast.
- **Top Up** button and key binding, and a **smart macro** (`/narmor macro`).
- **Plan window** (`/narmor`) with **Announce**, settings (also in Nullgate's Addon Config) and `/narmor check` with a bug report window to copy.
- Every rank and duration read from the Forever client (build 1.60.1.71139). Built on the shared Nullgate buff toolkit (`NullgateBuffKit.lua`).

### Good to know

- Soulstones and Healthstones stay with Nullgate's Shards & Stones.
- Warlock Armors is also a module of **Nullgate's Buffs**. If both are installed, Warlock Armors runs and they share your settings.
