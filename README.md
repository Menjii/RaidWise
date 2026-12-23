<p align="center">
  <img src="docs/images/RaidWise.png" width="120" height="120" alt="Golden owl on a leather raid journal">
</p>
<h1 align="center">RaidWise</h1>
<p align="center">
  A visual raid journal for WoW Forever<br>
  <strong>3 raids · 23 encounters · 4 roles</strong>
</p>
<p align="center">
  <a href="#screenshots">Screenshots</a> ·
  <a href="#installation">Installation</a> ·
  <a href="#first-pull">First pull</a> ·
  <a href="#encounters">Encounters</a> ·
  <a href="https://github.com/Menjii/RaidWise/issues">Report an issue</a>
</p>

<p align="center">
  <a href="docs/images/Bandalar-treants.png"><img src="docs/images/Bandalar-treants.png" alt="RaidWise showing Bandalar’s Treants phase in Hyjal Summit, with seven Treants grouped on the right flank"></a>
</p>

**How much of the fight do you want to know?** Pick your role and check your starting position. If you want to discover the mechanics as you play, stop there. Open **Full Tactic** when you want to see what happens next.

Type `/raidwise` or click the **owl beside your minimap**. The journal closes at the start of combat to clear your view. You can reopen it during the fight with either shortcut.

## Screenshots

Click any screenshot to see the full journal window.

| Onyxia’s Lair · Onyxia | Barrow Deeps · Khalith |
|:---:|:---:|
| [![Ranged positions highlighted in gold on both flanks](docs/images/Onyxia-ground.png)](docs/images/Onyxia-ground.png) | [![A dashed loop shows the Fixate route around Arrax](docs/images/Khalith-fixate.png)](docs/images/Khalith-fixate.png) |
| **Starting Map** · Select Ranged to highlight your starting positions. | **Fixate** · Follow the gold arrows to plan a route around Arrax. |

| Hyjal Summit · Elder Minderel | Barrow Deeps · Amethrax |
|:---:|:---:|
| [![Diamonds, squares and circles distinguish three dispel types](docs/images/Minderel-dispels.png)](docs/images/Minderel-dispels.png) | [![Geode Pulse instructions with setup, healing and movement tips](docs/images/Amethrax-pulses.png)](docs/images/Amethrax-pulses.png) |
| **Dispels** · Match each shape to poison, disease or curse. | **Text** · Review both Geode Pulses and prepare for the next move. |

Maps show example positions. RaidWise has no live player tracking, timers or combat alerts.

## Installation

**WoW Forever 1.60.1** · English, Polish, German, Spanish and French · No dependencies

### CurseForge App

We recommend installing it through the CurseForge App so you can manage updates there. Select your WoW Forever installation, search for **RaidWise** and click **Install**.

### Manual installation from GitHub Releases

Download the **`RaidWise-<version>.zip`** asset from [GitHub Releases](https://github.com/Menjii/RaidWise/releases). Skip the automatically generated source archives.

Extract the `RaidWise` folder into `_forever_/Interface/AddOns/`. Check that the file path ends in `AddOns/RaidWise/RaidWise.toc`.

### From source for developers and testers

To try unreleased changes, select the branch you want to test on GitHub and choose **Code → Download ZIP**. Extract the archive, rename the folder containing `RaidWise.toc` to `RaidWise` and place it in `_forever_/Interface/AddOns/`.

## First pull

Restart WoW and enable RaidWise in the AddOns menu. Type `/raidwise` or click the **owl icon next to your minimap** to open the journal.

Open the language menu beside Personal Notes and choose **English**, **Polski**, **Deutsch**, **Español** or **Français**. Both esES and esMX clients default to Spanish. All five cover 23 encounters. RaidWise remembers the choice for each character. Boss and ability names stay in English for easy reference.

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
| Barrow Deeps | Full Tactic | Chillhowl, Amethrax, Elder Tangleclaw, Khalith the Dreadspinner, Well of Sorrow, Ravus and Darlissa, Del'lynar Songwood, Sonya Darkhallow |
| Barrow Deeps | Mechanics Preview | Umbrinoth (hidden) |
| Hyjal Summit (20 players) | Full Tactic | Bandalar, Summit Guardian · Time-Lost Battalion · Old Gloomlurker · Kathris the Haunted · Elder Minderel · Council of Thorns · The Wild King · Ancient of Decay · Sylvestris Dusksong · Gharalis the Abyssal · Anara Chillwind · Tracker Stillwind · Nythus the Dreambound |

In Hyjal Summit, use **>** beside Encounters to reach entries 09–13 and **<** to return. You can tackle encounters in any order.

**Mechanics Preview** covers individual abilities. Use **>** in Barrow Deeps to find encounter 09. The maps suggest positions for individual mechanics. The exact sequence still needs raid verification.

## Feedback and development

When [reporting a problem](https://github.com/Menjii/RaidWise/issues), include the addon version, boss, role or phase, and steps to reproduce it. For a layout issue, include a screenshot and your UI scale.

Run the simulated WoW tests with Lua 5.1 and the packaging tests with Python 3.9 or newer.

```sh
lua5.1 tests/run.lua
python3 -B tests/test_package.py
```

[Encounter references and in-game checks](README.txt) · [Release guide](RELEASING.md)

## License

PT Serif by ParaType is distributed under the [SIL Open Font License](Media/PTSerif-OFL.txt).

Copyright © 2026 Menjii. [All rights reserved](LICENSE). RaidWise is free to download and use.
