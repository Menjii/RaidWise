local _,addon=...
local guide={
  title="Amethrax",npc=259907,raid="BARROW DEEPS   /   10 PLAYERS",
  hasMap=true,mapKey="amethrax",hintKey="Start near the wall",
  hints={
    {"Before the pull","Pick two tanks and agree on a direction around the room. Keep the next stretch of wall clear."},
    {"Positioning","Only the active tank starts in front. Everyone else stays behind Amethrax and moves with the group."}
  },
  roles={
    {"Tank","Start with your back to the wall. The other tank waits behind the boss with taunt ready."},
    {"Healer","Stay behind Amethrax. Keep both tanks in range and plan for consecutive bursts of group damage."},
    {"Melee","Start close behind the boss. Follow the back legs when the tank changes position."},
    {"Ranged","Use the open floor behind melee. Leave a lane along the wall for the tanks."}
  },
  phases={
    {name="1 - Pulses",range="Geode Pulse",rows={
      {"Set up","Place Amethrax at the edge facing the active tank. Keep the rest of the group behind the boss, including the second tank."},
      {"Geode Pulse x2","Expect two bursts of raid damage. Top up before the first and heal between hits. Use personal defensives if you are low."},
      {"Prepare to move","Locate the next free section of wall before Amethyst Attunement. The example route goes clockwise."}}},
    {name="2 - Move",range="Attunement",rows={
      {"Amethyst Attunement","After the second pulse a large Unstable Amethyst forms. Its nearby damage continues, so leave the area promptly."},
      {"Move together","Lead the boss clockwise along the edge. Take the shortest move that clears the crystal. Keep your back to the next wall for the knockback."},
      {"Settle behind","DPS and healers follow behind Amethrax. Both tanks prepare for three consecutive casts."}}},
    {name="3 - Swap",range="Crystal Breaker",rows={
      {"Three separate casts","Each Crystal Breaker knocks the active tank back, clears their threat and applies Jagged Wounds. Swap after EACH hit."},
      {"Tank rotation","If A takes hit one, B taunts immediately. After hit two A taunts back. After hit three B takes over again. Keep the boss facing away from the group."},
      {"Healing and mitigation","The first tank takes two hits in this sequence. Save mitigation for the repeat hit and heal the current target after each strike."}}},
    {name="4 - Reset",range="Expulsion",rows={
      {"Amethyst Expulsion","After the third hit, another Unstable Amethyst appears. Move out again. The earlier crystal still limits usable space."},
      {"Preserve the perimeter","Continue clockwise to the next clear spot. Avoid crossing back through crystals. Use the center to keep the raid behind the boss."},
      {"Repeat","Recheck tank assignments and prepare for two more Geode Pulses. Repeat the cycle until the boss falls."}}}
  }
}
guide.mapLegend={
  {{"Amethrax","Amethrax"}},
  {{"Amethrax","Amethrax"},{"Unstable","Unstable Amethyst"},{"LegendMove","Move together"}},
  {{"Amethrax","Amethrax"},{"Unstable","Unstable Amethyst"},{"LegendMove","Incoming tank"}},
  {{"Amethrax","Amethrax"},{"Unstable","Unstable Amethyst"},{"LegendMove","Next position"}}
}

guide.mapText={
  {"Opening positions","Two Geode Pulses","Start against the wall. Heal the group between pulses and prepare to move after the second."},
  {"First relocation","Red / Unstable Amethyst","Leave the crystal together. Follow the arrow along the wall, then face the boss away from the group."},
  {"Crystal Breaker","Taunt after each hit","The arrow shows the next tank moving in. Alternate A, B, A for the three hits. B takes over again after hit three."},
  {"Next clear spot","Red / Both crystals","Move again after Expulsion. Keep both crystals clear and set up for the next pair of pulses."}
}
function guide.drawings(art,caption,pin,layers)
  local opening={{1,105,34},{1,166,110},{3,70,126},{3,111,144},{3,153,158},{2,66,201},{2,208,186},{4,105,260},{4,173,244},{4,260,220}}
  local swap={{1,282,31},{1,242,141},{3,285,133},{3,324,121},{3,302,176},{2,179,156},{2,243,210},{4,103,205},{4,159,257},{4,275,272}}
  local reset={{1,344,275},{1,244,298},{3,253,251},{3,249,210},{3,210,270},{2,169,216},{2,165,306},{4,100,277},{4,92,190},{4,149,150}}
  local steps={{105,82,opening},{281,82,swap,"FirstMove"},{281,82,swap,"Taunt"},{298,273,reset,"NextMove"}}
  for i,f in ipairs(layers) do
    local step=steps[i]
    art(f,"Geode",188,188,376,"BACKGROUND")
    if i>1 then art(f,"Unstable",105,82,112,"BORDER") end
    if i==4 then art(f,"Unstable",281,82,112,"BORDER") end
    if step[4] then art(f,step[4],188,188,376,"ARTWORK") end
    art(f,"Amethrax",step[1],step[2],43)
    for _,p in ipairs(step[3]) do pin(f,p[1],p[2],p[3],26) end
    caption(f,95,342,186,"AMETHRAX",13)
  end
end
addon.amethrax=guide
