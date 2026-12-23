RaidWise 0.5.8-alpha | WoW Forever 1.60.1 | English, Polish, German, Spanish and French
Copy RaidWise (including the Media folder) to _forever_/Interface/AddOns/ and restart the game.
No dependencies.
Use the menu beside Personal Notes to choose English, Polski, Deutsch, Español or Français.
Your language choice is saved per character. Boss and ability names remain in English.
PT Serif by ParaType is included under the SIL Open Font License (Media/PTSerif-OFL.txt).

Type /raidwise or click the owl icon next to your minimap to open the journal.
The journal closes at the start of combat. Use either shortcut to reopen it during the fight.
All 23 encounters include maps with legends. Positions are illustrative.
Drag the owl to move it. Its position is saved per character.

Guide controls
Left pair: Hints or Full Tactic (Mechanics Preview for unverified encounters).
Right pair: Text or map. Starting Map shows the pull by role. Phase Map or
Mechanic Map follows the active tab. Switching views keeps your selected tab.
Opening another boss returns to hints in text view.

Test in town
1. Choose Onyxia's Lair. Switch roles. The active tab turns gold and the hint below the divider changes.
2. Open Starting Map. The preview only shows the pull. Switch roles and check the highlighted marker.
   Shield = tank, cross = healer, crossed swords = melee DPS, bow = ranged DPS.
   The gold ring follows the selected role. The cave is an illustrated schematic.
3. Choose Full Tactic. Switch between the three phases and open each map.
4. Hints hides spoilers. Escape closes the guide. Reopening starts with hints.
5. Drag the window and check text at your UI scale. Entering combat closes the guide. Reopen it during combat with /raidwise or the owl icon.
For errors, use /console scriptErrors 1 and /reload. Save the first error and line number.

Maps are illustrative and do not track the encounter. Phase thresholds are approximate.
Barrow Deeps
Choose Barrow Deeps on the left. All nine encounters have maps with legends.
Use > for Umbrinoth (09). The first eight encounters have full guides.
Personal Notes saves up to 3000 characters per encounter per character. Click Done to return.
Use /reload after editing to check persistence. WoW writes saved variables on reload or logout.
When entering a supported raid, the browser selects its first encounter without opening the window.
Automatic selection uses English instance names and also recognizes Onyxia by instance ID.
Portraits use client creature models. Missing models fall back to an icon.

Barrow Deeps references
https://forevermeta.me/en/guides/wow-forever-barrow-deeps-raid-guide
https://www.method.gg/wow-forever/raids/the-barrow-deeps/chillhowl
https://www.icy-veins.com/wow-forever/ravus-and-darlissa-boss-guide
https://www.icy-veins.com/wow-forever/dellynar-songwood-boss-guide
https://www.icy-veins.com/wow-forever/sonya-darkhallow-boss-guide

Sources reviewed on 2026-12-15
https://forevermeta.me/en/guides/wow-forever-onyxia-lair-guide
https://raiddex.com/en/wow-forever/guides/onyxia-raid-guide

Automated tests
From the repository root with Lua 5.1 installed, run:
  luac5.1 -p *.lua tests/*.lua
  lua5.1 tests/run.lua
Use luac and lua if those names point to 5.1 on your system.
GitHub Actions runs both checks on pushes and pull requests.
The harness reads RaidWise.toc and loads the addon in a fresh simulated UI for each suite.
Notes tests simulate a reload in memory. Confirm real persistence, layout, creature models
and client API compatibility in WoW. Do not include tests or .github in the addon ZIP.

Chillhowl | 0.5.1-alpha
Select Barrow Deeps > Chillhowl > Starting Map. Change roles to highlight starting spots.
Full Tactic > Phase Map reveals Spread, Run out and Reset. These are recurring
steps, not health phases. The example uses two tanks, two healers and six DPS.
The map is schematic. The red overlay represents Furious Smash, not Blizzard.
Strategy and positioning references reviewed 2026-12-15
https://www.method.gg/wow-forever/raids/the-barrow-deeps/chillhowl
https://guildos.me/forever/raids/barrow-deeps/chillhowl?lang=en

Amethrax | 0.5.1-alpha
Full Tactic > Phase Map covers a repeating cycle. The example shows two tanks,
two healers and six DPS. Crystal locations, danger areas and distances are schematic.
https://www.method.gg/wow-forever/raids/the-barrow-deeps/amethrax

Elder Tangleclaw | 0.5.2-alpha
Select Starting Map for the opening spread. Full Tactic unlocks a sample pair
and the 30% overlap. Wind last offers an alternate order for the same overlap.
The arena and locations are schematic. No live tracking.
https://www.method.gg/wow-forever/raids/the-barrow-deeps/elder-tangleclaw

Khalith and Arrax | 0.5.3-alpha
Open Barrow Deeps > Khalith > Starting Map. Select Full Tactic and Phase Map
to compare Setup, Fixate and Rescue. These views show situations, not timed phases.
One ranged player illustrates Fixate. The target and path can change.
The illustrated arena, distances and clockwise direction are examples only.
https://www.method.gg/wow-forever/raids/the-barrow-deeps/khalith-the-dreadspinner

Well of Sorrow | 0.5.4-alpha
Open Barrow Deeps > Well of Sorrow > Starting Map. Full Tactic unlocks
Setup, Power, Tears and Burn. The examples illustrate decisions during the
fight. Targets, distances and pool positions are illustrative.
https://www.method.gg/wow-forever/raids/the-barrow-deeps/well-of-sorrow
https://guildos.me/forever/raids/barrow-deeps/well-of-sorrow?lang=en

Barrow Deeps | Updated guides
https://www.method.gg/wow-forever/raids/the-barrow-deeps/elder-tangleclaw
https://www.method.gg/wow-forever/raids/the-barrow-deeps/ravus-and-darlissa
https://www.method.gg/wow-forever/raids/the-barrow-deeps/dellynar-songwood
https://www.method.gg/wow-forever/raids/the-barrow-deeps/sonya-darkhallow
Umbrinoth | Mechanics Preview
https://www.icy-veins.com/wow-forever/umbrinoth-boss-guide
https://www.hotspawn.com/world-of-warcraft/news/barrow-deeps-secret-boss-umbrinoth-wow-forever

Hyjal Summit (20 players)
Use > beside ENCOUNTERS for 09-13 and < to return. Numbers are for navigation.
Bandalar has a Full Tactic with four views of one phase. Time-Lost Battalion covers both rounds and all three bosses. Old Gloomlurker shows a compact starting group, search sectors and a ground ping. Kathris shows three Soul Rip waves. Elder Minderel covers both phases and dispel assignments. Council of Thorns shows four simultaneous tank assignments. The Wild King has a separate pull map and four form tabs. Ancient of Decay covers dispel placement and group movement. Sylvestris Dusksong includes all three phases. Gharalis covers the shoreline and Kathris burst window. Anara covers both mark types and movement around the well. Tracker Stillwind covers fire, frost traps and wind shifts. Nythus covers lightning, brambles and Dreamless Waking. All 13 encounters have Full Tactic guides. The maps illustrate
example assignments. Distances and terrain are schematic.
References
https://guildos.me/forever/raids/hyjal-summit?lang=en
https://www.method.gg/wow-forever/raids/hyjal-summit/bandalar
https://www.method.gg/wow-forever/raids/hyjal-summit/time-lost-battalion
https://www.method.gg/wow-forever/raids/hyjal-summit/old-gloomlurker
https://www.method.gg/wow-forever/raids/hyjal-summit/kathris-the-haunted
https://www.method.gg/wow-forever/raids/hyjal-summit/elder-minderel
https://www.method.gg/wow-forever/raids/hyjal-summit/council-of-thorns
https://www.method.gg/wow-forever/raids/hyjal-summit/the-wild-king
https://www.method.gg/wow-forever/raids/hyjal-summit/ancient-of-decay
https://www.method.gg/wow-forever/raids/hyjal-summit/sylvestris-dusksong
https://www.method.gg/wow-forever/raids/hyjal-summit/gharalis-the-abyssal
https://www.method.gg/wow-forever/raids/hyjal-summit/anara-chillwind
https://www.method.gg/wow-forever/raids/hyjal-summit/tracker-stillwind
https://www.method.gg/wow-forever/raids/hyjal-summit/nythus-the-dreambound
