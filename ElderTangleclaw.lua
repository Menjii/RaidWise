local _,addon=...
local guide={
  title="Elder Tangleclaw", npc=259904, raid="BARROW DEEPS   /   10 PLAYERS",
  hasMap=true, mapKey="elder", hintKey="Keep 5+ yards apart",
  hints={
    {"Before the pull","Pick a target caller. Keep a direct single-target attack ready and agree who will cover distant targets."},
    {"Spacing","Give each player at least 5 yards. Choose a gap to move through without crossing another player."}
  },
  roles={
    {"Tank","Hold the boss where melee can reach both sides. Keep a defensive available for sudden pressure."},
    {"Healer","Cover opposite sides of the group. Make sure both healers can reach the tank."},
    {"Melee","Take separate spots around the boss. Decide who switches first to a nearby target."},
    {"Ranged","Spread around the outside. Cover your side of the room and leave a path for allies to move."}
  },
  phases={
    {name="1 - Spread",range="Setup",rows={
      {"Chain Lightning","Lightning can jump between nearby players. Stay at least 5 yards apart, even when switching targets."},
      {"Set assignments","This example uses one tank, two healers and seven DPS. A second tank also works. Split ranged coverage so either side can get help."},
      {"Plan the finish","Reserve group healing, mitigation and burst damage for Totemic Resurgence at 30% health."}}},
    {name="2 - Totems",range="Random pair",rows={
      {"Two random totems","Focus active totems with single-target attacks. Break Crushing Waters immediately, then follow the agreed order. The map shows one possible pair."},
      {"Fire and Wind","Fire pulses become more dangerous with each stack. Heal the raid between pulses. Wind speeds up melee hits on the tank. Rotate defensives and focus healing."},
      {"Water and Crushing Waters","Break the bubble itself to free a trapped player. Prioritize trapped healers immediately. Melee can rescue nearby allies while ranged cover distant targets."},
      {"Earth","Pick up Raging Rumblers. Killing the Earth totem removes its adds. Restore your spread after each switch."}}},
    {name="3 - Resurgence",range="30% health",rows={
      {"Totemic Resurgence","All four elements become active at 30%. Existing totems heal to full. If a totem is nearly dead, finish it before pushing through the threshold."},
      {"Focus together","Break Crushing Waters first. Default: Fire, Wind, Water, Earth. If tanks can handle faster hits, try Fire, Water, Earth, Wind."},
      {"Survive the overlap","Use raid healing for Fire and tank defensives for Wind. Collect the adds while DPS focus the totems. Keep your spacing until the boss falls."}}}
  }
}
guide.mapLegend={
  {{"Elder","Elder Tangleclaw"}},
  {{"Elder","Elder Tangleclaw"},{"TotemFire","Fire totem"},{"TotemWind","Wind totem"}},
  {{"TotemFire","Fire totem"},{"TotemWind","Wind totem"},{"TotemWater","Water totem"},{"TotemEarth","Earth totem"}}
}

guide.mapText={
  {"Opening spread","Chain Lightning","Keep 5+ yards between players. Preserve gaps when switching targets. Example group: one tank, two healers and seven DPS."},
  {"Example pair","Fire first, then Wind","Two random totems appear. Attack them directly. Heal through Fire pulses and protect the tank against Wind."},
  {"Resurgence at 30%","Numbers / Totem priority","Break bubbles first. Numbers show the default. With tank cooldowns, try Fire, Water, Earth, Wind."}
}
-- Alternate priority for the same 30% event, not an extra phase.
guide.phases[4]={name="Wind last",range="30% health",rows={
  guide.phases[3].rows[1],
  {"Wind last","Break bubbles first. Kill Fire, Water, Earth, then Wind. Cover the tank with cooldowns until Wind falls."},
  guide.phases[3].rows[3]
}}
local standard=guide.mapLegend[3]
guide.mapLegend[4]={standard[1],standard[3],standard[4],standard[2]}
guide.mapText[4]={"Wind last","","Break bubbles first. Kill Fire, Water, Earth, then Wind. Cover the tank with cooldowns until Wind falls."}
local players={{1,188,119},{2,55,187},{2,321,187},{3,141,175},{3,235,175},{3,188,229},{4,145,67},{4,231,67},{4,145,302},{4,231,302}}
local totems={TotemFire={"Fire",81,104},TotemWind={"Wind",295,104},TotemWater={"Water",295,252},TotemEarth={"Earth",81,252}}
function guide.drawings(art,caption,pin,layers)
  for i,f in ipairs(layers) do
    art(f,"Grove",188,188,376,"BACKGROUND")
    art(f,"Elder",188,177,44)
    for _,p in ipairs(players) do pin(f,p[1],p[2],p[3],26) end
    local rank=0
    for _,entry in ipairs(guide.mapLegend[i]) do
      local t=totems[entry[1]]
      if t then
        art(f,entry[1],t[2],t[3],39)
        rank=rank+1
        caption(f,t[2]-40,t[3]+21,80,rank..". "..t[1],13)
      end
    end
    caption(f,78,342,220,"ELDER TANGLECLAW",13)
  end
end
addon.elder=guide
