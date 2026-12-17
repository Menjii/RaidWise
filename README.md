<p align="center">
  <img src="docs/images/RaidWise.png" width="120" height="120" alt="Golden owl on a leather raid journal">
</p>
<h1 align="center">RaidWise</h1>
<p align="center">
  A pre-pull raid journal for WoW Forever<br>
  <strong>3 raids · 22 encounters · 4 roles</strong>
</p>
<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#first-pull">First pull</a> ·
  <a href="#encounters">Encounters</a> ·
  <a href="https://github.com/Menjii/RaidWise/issues">Report an issue</a>
</p>

Outside combat, type `/raidwise` or click the **owl icon next to your minimap** to open the journal.

Want to discover the fight yourself? Pick your role and check where to stand.
When you want more detail, open the tactics for a phase and follow the movement on the map.
RaidWise closes when combat begins. It provides no live tracking, timers or alerts.

| Starting Map · Onyxia | Phase Map · Khalith |
|:---:|:---:|
| [![Onyxia with ranged positions highlighted in gold](docs/images/Onyxia-ground.png)](docs/images/Onyxia-ground.png) | [![Example Fixate route around Arrax](docs/images/Khalith-fixate.png)](docs/images/Khalith-fixate.png) |
| Select Ranged to highlight the outer flanks. | Follow the arrows to see an example escape route. |

## Installation

**WoW Forever 1.60.1** · English · No dependencies

### CurseForge App

We recommend installing it through the CurseForge App so you can manage updates there. Select your WoW Forever installation, search for **RaidWise** and click **Install**.

### Manual installation from GitHub Releases

When a release is available, download the **`RaidWise-<version>.zip`** asset from [GitHub Releases](https://github.com/Menjii/RaidWise/releases). Skip the automatically generated source archives.

Extract the `RaidWise` folder into `_forever_/Interface/AddOns/`. Check that the file path ends in `AddOns/RaidWise/RaidWise.toc`.

### From source for developers and testers

To try unreleased changes, select the branch you want to test on GitHub and choose **Code → Download ZIP**. Extract the archive, rename the folder containing `RaidWise.toc` to `RaidWise` and place it in `_forever_/Interface/AddOns/`.

## First pull

Restart WoW and enable RaidWise in the AddOns menu. Outside combat, type `/raidwise` or click the **owl icon next to your minimap** to open the journal.

Drag the owl around the minimap to reposition it. RaidWise saves its position for each character.

1. Choose a raid and boss. **Hints** opens in text view. Pick **Tank**, **Healer**, **Melee** or **Ranged**.
2. Select **Starting Map** to highlight your role in gold. Stop here to keep the rest of the fight a surprise.
3. For more detail, select **Full Tactic** or **Mechanics Preview**. Pick a tab and switch between **Text** and the map without losing your place.
4. Save assignments in **Personal Notes**. Each character has up to 3,000 characters of notes per encounter. **Done** returns to the previous view.

Entering a supported raid selects its first encounter without opening the journal.
Drag the window to move it. Press Escape to close it.

## Encounters

| Raid | Guide | Bosses |
|---|---|---|
| Onyxia’s Lair | Full Tactic | Onyxia |
| Barrow Deeps | Full Tactic | Chillhowl, Amethrax, Elder Tangleclaw, Khalith the Dreadspinner, Well of Sorrow |
| Barrow Deeps | Mechanics Preview | Ravus and Darlissa, Del'lynar Songwood, Sonya Darkhallow |
| Hyjal Summit (20 players) | Full Tactic | Bandalar, Summit Guardian · Time-Lost Battalion · Old Gloomlurker · Kathris the Haunted · Elder Minderel · Council of Thorns · The Wild King · Ancient of Decay · Sylvestris Dusksong · Gharalis the Abyssal · Anara Chillwind · Tracker Stillwind |
| Hyjal Summit (20 players) | Mechanics Preview | Nythus the Dreambound |

Use **>** beside Encounters to reach entries 09–13 and **<** to return.
Bandalar has a dedicated arena with Setup, Treants, Roots and Wrath tabs. Time-Lost Battalion covers the two rounds, Vaelorian, Basaltus and Astraea. Old Gloomlurker covers the swap, search groups and Horror separation. Kathris shows Soul Rip assignments at 30%, 20% and 10%. Elder Minderel covers the rescue, add priority, Cyclone and dispels. Council of Thorns uses one tab per boss for simultaneous assignments. The Wild King has a separate pull map because the opening form is random. Ancient of Decay shows how to keep dispel patches out of the movement path. Sylvestris Dusksong covers Charged Shot, Ruination and the shared-health phase. Gharalis shows water access, pool placement and the switch to Kathris. Anara covers the two mark types, Starfall movement and Singularity. Tracker Stillwind shows the volley, frost traps and two example wind directions. Nythus has a preview with a starting lineup and one mechanic.
The numbers are journal entries, not a required kill order.

All maps show example positions. **Mechanics Preview** illustrates individual abilities.
The suggested responses and cast order still need raid verification.

## Feedback and development

When [reporting a problem](https://github.com/Menjii/RaidWise/issues), include the addon version, boss, role or phase, and steps to reproduce it. For a layout issue, include a screenshot and your UI scale.

Run the simulated WoW tests with Lua 5.1 and the packaging tests with Python 3.9 or newer.

```sh
lua5.1 tests/run.lua
python3 -B tests/test_package.py
```

[Encounter references and in-game checks](README.txt) · [Release guide](RELEASING.md)

## License

Copyright © 2026 Menjii. [All rights reserved](LICENSE). RaidWise is free to download and use.
