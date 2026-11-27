**Nullgate's Mage Intellect** is a mage addon for **World of Warcraft: Forever**. It keeps **Arcane Intellect** up on your group at the right rank, uses **Arcane Brilliance** in a raid, and keeps your armor up, sharing the work automatically with every other mage running the addon.

> **Beta:** this is an early test version and we're looking for mages to try it. If something doesn't work, run `/nmage check`, then send us the results with a short description.

---

## Features

- **Arcane Intellect** on your group at the highest rank each player can take.
- **Arcane Brilliance in a raid** when everyone in the group can take it and you carry Arcane Powder, with a warning when the powder runs low. Otherwise single buffs on whoever needs one most.
- **Amplify Magic or Dampen Magic** (off by default): switch one on in the settings for fights that need it.
- **Shared between mages:** every mage running the addon works out the same plan with no setup. In a party each buff goes to one mage; in a raid the groups are split between mages.
- **Your armor:** a button when it's missing or running out. By default it's the best one you know (Mage Armor, then Ice Armor, then Frost Armor), or pick the one you want.
- **Party frames:** your bar shows a row per party member (or per raid group) with the time left. Click a row to cast.
- **Top Up** and a **smart macro** that buffs your friendly target, puts on your armor when it's missing or running out, and otherwise tops up your group.
- **Accurate durations:** read from the Forever client, where Arcane Intellect lasts an hour.
- **Plan window** with an **Announce** button, and **settings** in their own window or inside Nullgate's Addon Config.

---

## How It Works

1. **Join a group.** The addon finds the other mages running it.
2. **The plan is shared out.** Each mage gets some buffs, or some raid groups.
3. **Your bar shows your share,** plus your armor when it needs renewing. The bar hides while everything is fresh.

---

## Slash Commands

| Command | Action |
| :--- | :--- |
| `/nmage` | Show or hide the buff plan. |
| `/nmage announce` | Post the plan to group chat. |
| `/nmage config` | Open the settings. |
| `/nmage lock` / `/nmage unlock` | Lock or unlock the bar. |
| `/nmage reset` | Reset the bar's position. |
| `/nmage macro` | Make the smart buff macro and put it on your cursor. |
| `/nmage check` | Test the addon in your game client and open a bug report to copy. |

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

The addon uses your game's language automatically. You can switch at any time in the settings; it applies after a `/reload`. The translations were made with machine assistance, so some wording may not be quite right. Corrections are welcome: send a message here on CurseForge or [report on our website](https://nullgatestudios.com/report?addon=mage-intellect).

---

## Installation

1. Download the latest release.
2. Extract the `NullgatesMageIntellect-Forever` folder into the `Interface\AddOns` folder of your World of Warcraft: Forever installation.
3. Log in on a mage and type `/nmage config`.

---

## Good to Know

- **Also in Nullgate's Buffs:** Mage Intellect is part of the all-in-one **Nullgate's Buffs**. If you have both, Mage Intellect runs and they share your settings.
- **Conjuring food and water** is handled by **Nullgate's Food & Water**.
- **Spells can't be changed during combat.** If a target changes mid-fight, your bar updates as soon as combat ends.
- Buffs from mages without the addon count too: the addon won't recast a buff someone else already put up.
