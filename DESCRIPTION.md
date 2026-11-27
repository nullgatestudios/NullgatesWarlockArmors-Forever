**Nullgate's Warlock Armors** is a warlock addon for **World of Warcraft: Forever**. It keeps your armor up, **Fel Armor**, **Demon Armor** or **Demon Skin**, and keeps **Unending Breath** and **Detect Invisibility** on your group at the right rank, sharing the work automatically with every other warlock running the addon.

> **Beta:** this is an early test version and we're looking for warlocks to try it. If something doesn't work, run `/narmor check`, then send us the results with a short description.

---

## Features

- **Your armor:** a button appears when your armor is missing or running out. By default it's the best one you know (Forever's new **Fel Armor**, then Demon Armor, then Demon Skin), or pick the one you want in the settings.
- **Unending Breath and Detect Invisibility** on your group, at the highest rank each player can take. Buffs a player is too low for are skipped (Detect Invisibility needs level 16).
- **Shared between warlocks:** every warlock running the addon works out the same plan with no setup. In a party each buff goes to one warlock; in a raid the groups are split between warlocks.
- **Party frames:** your bar shows a row per party member (or per raid group) with the time left. Click a row to cast.
- **Top Up:** one button, or key binding, for whoever needs a buff next.
- **Smart macro:** one action-bar button that buffs your friendly target, puts on your armor when it's missing or running out, and otherwise tops up your group.
- **Accurate durations:** read from the Forever client (armors 30 minutes, Unending Breath and Detect Invisibility 10 minutes).
- **Plan window** with an **Announce** button, and **settings** in their own window or inside Nullgate's Addon Config.

---

## How It Works

1. **Join a group.** The addon finds the other warlocks running it.
2. **The plan is shared out.** Each warlock gets some buffs, or some raid groups.
3. **Your bar shows your share,** plus your armor when it needs renewing. The bar hides while everything is fresh.

---

## Slash Commands

| Command | Action |
| :--- | :--- |
| `/narmor` | Show or hide the buff plan. |
| `/narmor announce` | Post the plan to group chat. |
| `/narmor config` | Open the settings. |
| `/narmor lock` / `/narmor unlock` | Lock or unlock the bar. |
| `/narmor reset` | Reset the bar's position. |
| `/narmor macro` | Make the smart buff macro and put it on your cursor. |
| `/narmor check` | Test the addon in your game client and open a bug report to copy. |

Key bindings for **Top Up your buffs** and **Put on your armor** are under Key Bindings > AddOns.

---

## Supported Languages

All 10 languages the game client runs in:

- English
- Deutsch (German)
- Español (Spanish)
- Français (French)
- Italiano (Italian)
- Português do Brasil (Brazilian Portuguese)
- Русский (Russian)
- 한국어 (Korean)
- 简体中文 (Simplified Chinese)
- 繁體中文 (Traditional Chinese)

The addon uses your game's language automatically. You can switch at any time in the settings; it applies after a `/reload`. The translations were made with machine assistance, so some wording may not be quite right. Corrections are welcome: send a message here on CurseForge or [report on our website](https://nullgatestudios.com/report?addon=warlock-armors).

---

## Installation

1. Download the latest release.
2. Extract the `NullgatesWarlockArmors-Forever` folder into the `Interface\AddOns` folder of your World of Warcraft: Forever installation.
3. Log in on a warlock and type `/narmor config`.

---

## Good to Know

- **Also in Nullgate's Buffs:** Warlock Armors is part of the all-in-one **Nullgate's Buffs**. If you have both, Warlock Armors runs and they share your settings.
- **Soulstones and Healthstones** are handled by **Nullgate's Shards & Stones**.
- **Spells can't be changed during combat.** If a target changes mid-fight, your bar updates as soon as combat ends.
- Buffs from warlocks without the addon count too: the addon won't recast a buff someone else already put up.
