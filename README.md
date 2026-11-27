# Nullgate's Mage Intellect - Forever

> **Status: beta** (1.0.0-beta.1). Looking for mages to test it. See [CHANGELOG.md](CHANGELOG.md).

**Nullgate's Mage Intellect** is a mage addon for **World of Warcraft: Forever**. It shares Arcane Intellect (Arcane Brilliance in a raid) and optional Amplify or Dampen Magic between every mage running it, and keeps your armor up. It's also a module of [Nullgate's Buffs](https://github.com/nullgatestudios/NullgatesBuffs-Forever).

## How It Works

1. **Data:** `tools/generate_buff_data.py` reads every rank, level and duration from the newest Forever build on wago.tools (product `wowf`) into `Data/Buffs.lua`: the group buffs (with Arcane Brilliance and its reagent) and the armors (Mage, Ice, Frost).
2. **Engine (`Engine.lua`, pure):** slots are the party or each raid group. For every buff, the mages who know it and switched it on share the slots, rotated by name, so every copy computes the same plan from the same hello messages (prefix `NGMage`).
3. **Plan (`Plan.lua`):** a party row per member (your most urgent buff for them); a raid row per group, cast as Arcane Brilliance when the group's lowest member can take it and you carry Arcane Powder, else on whoever in it needs a buff most. A rank reaches targets up to 10 levels below the level it's learned at. Your armor: the one picked in the settings, else the best you know.
4. **Bar, smart macro, plan window, settings and `/nmage check`** use the shared toolkit `NullgateBuffKit.lua` (see the suite's AI_GUIDE.md).

## Slash Commands

| Command | Action |
| :--- | :--- |
| `/nmage` | Show or hide the buff plan. |
| `/nmage announce` | Post the plan to group chat. |
| `/nmage config` | Open the settings. |
| `/nmage lock` / `unlock` | Lock or unlock the bar. |
| `/nmage reset` | Reset the bar's position. |
| `/nmage macro` | Make the smart buff macro. |
| `/nmage check` | Self test and bug report window. |

## Tests

```
lua tests/run.lua      # data, ranks, levels, sharing, messages
lua tests/smoke.lua    # the whole addon with stand-in game API (Buffs runs it against its module too)
lua tests/locales.lua  # every string in all 10 languages
```

`package.ps1` runs them and builds the zip.
