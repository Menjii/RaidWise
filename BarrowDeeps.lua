local _, a = ...
local ony=a.guide
ony.npc,ony.hasMap=10184,true
local bosses={}
a.raids={{name="Onyxia's Lair", bosses={ony}}, {name="Barrow Deeps", bosses=bosses}}
local function boss(name,short,id,hint,position,roles,rows,preview)
  local g={title=name,short=short,npc=id,raid="BARROW DEEPS   /   10 PLAYERS",
    hints={{"Before the pull",hint},{"Positioning",position}},roles={},preview=preview,
    phases={{name="Encounter",range=preview and "Preview" or "Fight plan",rows=rows}}}
  for i,r in ipairs(ony.roles) do g.roles[i]={r[1],roles[i]} end
  bosses[#bosses+1]=g
end

boss("Chillhowl","Chillhowl",259867,
  "Choose a tank swap call and reserve a movement ability for a sudden pull.",
  "Spread five yards apart. Keep a clear route away from the boss.",
  {"Agree on a swap before the pull.","Keep both tanks in range as the group moves.","Plan a fast exit from melee.","Leave a gap between your lane and the next player."},
  {{"Bitter Cold","Stacks persist. Plan the first tank swap around ten stacks and rotate defensives as incoming damage rises."},
   {"Frigid Squall into Furious Smash","As soon as the pull starts, run out. Aim for 20 yards of clearance before the smash. Wait for the impact before returning."},
   {"Stalagmite Upheaval","Keep your spread as you reset. Sidestep incoming snowballs and reposition the boss away from ice."}})

boss("Amethrax","Amethrax",259907,
  "Pick a direction to move around the room. Make sure both tanks know the route.",
  "Start near a wall. Leave the space in front of the boss to the active tank.",
  {"Keep your back to the wall.","Reserve group healing for consecutive hits.","Follow the boss from behind.","Stay ahead of the group's movement without crossing the front."},
  {{"Crystal Breaker","The frontal attack hits three times and knocks the tank back. Have the other tank take over after the sequence, keeping the boss pointed away."},
   {"Crystal placement","As a large crystal appears, move along the wall in the agreed direction. Small steps preserve floor space."},
   {"Geode Pulse","Prepare for two waves of raid damage. Heal between pulses and keep moving until everyone is clear of the crystal."}})

boss("Elder Tangleclaw","Elder Tangleclaw",259904,
  "Make sure everyone can switch targets quickly. Pick one player to call priorities.",
  "Keep ranged players separated by roughly eight yards.",
  {"Keep the boss accessible to melee.","Assign a backup healer for emergencies.","Keep a quick single-target attack ready.","Watch for targets beyond melee reach."},
  {{"Chain Lightning","Stay spread, including while changing targets. Avoid running through a group of ranged players."},
   {"Totems","Use direct attacks. Focus Fire first, then Wind, Water and Earth. Do not rely on area damage."},
   {"Water bubbles","Attack trapped players' bubbles, starting with healers. Destroying the Water totem alone will not free them."},
   {"Final 30%","All four totems can appear together. Save burst damage and healing cooldowns for this overlap."}})

boss("Khalith the Dreadspinner","Khalith",259902,
  "Assign slows and poison removal. Decide who calls target switches.",
  "Leave an open loop around the group for anyone being chased.",
  {"Mark a stable tanking spot.","Plan poison dispels and tank cooldowns.","Do not cut across the runner's path.","Keep a slow ready and watch both health bars."},
  {{"Khalith and Arrax","Tank Broodweaver Arrax. The player chased by Khalith runs around the outside while others maintain slows. Watch for target changes."},
   {"Dreadful Pierce","Rotate mitigation for each hit on the tank. During Ruinous Blight, remove poisons and cover raid damage."},
   {"Cocoons and the finish","Free trapped teammates immediately. Balance damage across both enemies so they die close together."}})

boss("Well of Sorrow","Well of Sorrow",259866,
  "Agree on three separate drop locations and a call for the final burn.",
  "Keep one player in melee range at all times. Leave space around the group.",
  {"Maintain melee contact.","Plan group healing and a separate tank cooldown.","Make sure someone stays in if you move out.","Leave room to spread without losing sight of healers."},
  {{"Power Overwhelming","Affected players gain offensive power but hurt nearby allies. Stay eight yards away from others and watch your stacks."},
   {"Corrupted Tears","Place the three green pools apart. Use them to clear dangerous stacks. Coordinate resets so the group does not waste pools."},
   {"Hydraulic Press and Merciless Flood","Use mitigation on the tank for Press and group healing for Flood. Keep someone in melee throughout."},
   {"Closing the fight","Watch the four-minute limit. Around 30%, decide whether healing can support a final push without further resets."}})

boss("Ravus and Darlissa","Ravus & Darlissa",259905,
  "Assign a caller to track both sides. Agree on a starting split.",
  "Use opposite sides as landmarks and leave the middle open.",
  {"Keep both enemies visible.","Cover both groups before movement starts.","Watch your allegiance when switching targets.","Keep extra space between partners."},
  {{"Shared health","The pair share a health pool. Prioritize a stable split over trying to equalize their health."},
   {"Subjects","Track Ravus Reverers and Darlissa Devotees. Either boss enrages at seven followers. Call an imbalance before it reaches that threshold."},
   {"Primal Attraction","Linked players are forced toward each other. Start far apart to buy time. Contact triggers Love Crazed. Verify the release method with your group."}},true)

boss("Del'lynar Songwood","Del'lynar Songwood",259911,
  "Agree on a rotation for intercepts. Call out when you cannot take another hit.",
  "Leave room between players and avoid blocking each other's escape routes.",
  {"Leave a clear approach to your position.","Plan healing after each intercept.","Know who takes the next hit.","Move away from others if marked."},
  {{"Runic Tempest","A marked player pulses damage for 12 seconds. Keep more than five yards away from allies."},
   {"Arcane Orb","The orb starts with four charges. Three different interceptors can reduce it to one before it hits the target. Avoid repeat hits during the 30-second vulnerability."},
   {"Inexorable Advance","Stay more than ten yards from the boss and his images as they move. Wait for the mana pools to fade before crossing their path."}},true)

boss("Sonya Darkhallow","Sonya Darkhallow",259912,
  "Plan healing coverage for sustained damage and agree on a direction to move.",
  "Keep a clear stretch of floor available for the group to relocate.",
  {"Move toward open ground as space shrinks.","Stagger cooldowns across sustained damage.","Keep an exit clear near the boss.","Leave gaps for players moving out."},
  {{"Fan of Knives","Prepare for several seconds of physical damage followed by periodic damage. Keep healing after the channel ends."},
   {"Enveloping Shadows","Expect continuous shadow damage while Sonya is hidden. Move away from the location targeted by her ambush and avoid crossing another player."},
   {"Shadow Barrage","Move away from the shadow pool left by the knives. Use adjacent open space to avoid cutting the room in half."}},true)
