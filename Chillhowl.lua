local _,addon=...
local guide={
  title="Chillhowl", npc=259867, raid="BARROW DEEPS   /   10 PLAYERS",
  hasMap=true, mapKey="chillhowl",
  hints={
    {"Before the pull","Choose a fresh stretch of wall and agree on a tank swap call. Save a movement ability for a sudden pull."},
    {"Spacing","Keep at least 5 yards between players. Leave a clear path from the boss toward open ground."}
  },
  roles={
    {"Tank","Start near the edge. Keep open floor behind the group and agree on a direction to move."},
    {"Healer","Split coverage across the middle. Stay in range of both tanks while leaving room to move."},
    {"Melee","Take separate spots near the boss. Pick an exit lane that does not cross the other melee."},
    {"Ranged","Fan out across open ground. Keep a gap on each side so you can sidestep without running into an ally."}
  },
  phases={
    {name="1 - Spread",range="Setup",rows={
      {"Rime Slam","Healers, prepare a fast heal on the active tank after each hit. Tanks, rotate mitigation and call the swap before the next hit becomes dangerous."},
      {"Bitter Cold","Stacks persist. Share them between tanks and judge swaps by incoming damage and available cooldowns."},
      {"Stalagmite Upheaval","Two spikes travel toward players. Maintain at least 5 yards of separation so an eruption does not hit a neighbor."},
      {"Snowlder Toss","If targeted, let the cast finish, then move off the landing spot. Stay away from nearby players until the snowball lands."}}},
    {name="2 - Run out",range="Squall",rows={
      {"Frigid Squall","Run away as soon as the pull starts. Keep moving against it for the entire channel, about 10 seconds. Tanks and melee need a clear route out."},
      {"Blizzard","The storm deals ongoing damage during the pull. Use movement skills and defensives as needed. Healers, keep the group healthy while moving."},
      {"Furious Smash","Everyone must be more than 20 yards from Chillhowl when the pull ends. Wait for impact before returning. The red circle marks Smash only."}}},
    {name="3 - Reset",range="Repeat",rows={
      {"Frozen ground","The impact leaves a damaging patch. Skirt the edge of the ice. Do not run straight back through the old tank spot."},
      {"Move the boss","Lead Chillhowl along the perimeter to fresh ground. Use whichever direction leaves the most open floor for the next escape."},
      {"Rebuild the spread","Recheck tank stacks and healing range. Give everyone at least 5 yards again, then repeat the cycle."}}}
  }
}
function guide.drawings(art,caption,pin,layers)
  local pins={
    {{1,311,86},{1,296,145},{3,225,84},{3,224,132},{3,259,155},{2,154,70},{2,175,182},{4,80,124},{4,109,225},{4,212,261}},
    {{1,267,266},{1,215,230},{3,118,106},{3,151,228},{3,175,165},{2,90,177},{2,209,294},{4,83,70},{4,69,250},{4,294,310}},
    {{1,64,78},{1,66,142},{3,109,155},{3,154,141},{3,151,73},{2,75,201},{2,201,206},{4,85,272},{4,174,276},{4,270,240}}
  }
  for i,frame in ipairs(layers) do
    art(frame,"Frosthall",188,188,376,"BACKGROUND")
    if i>1 then art(frame,i==2 and "Smash" or "IcePatch",188,188,376,"BORDER") end
    local x=i==3 and 104 or 268
    art(frame,"FrostBeast",x,107,40)
    caption(frame,96,340,184,"CHILLHOWL",13)
    for _,p in ipairs(pins[i]) do pin(frame,p[1],p[2],p[3],26) end
  end
end
guide.mapLegend={
  {{"FrostBeast","Chillhowl"}},
  {{"FrostBeast","Chillhowl"},{"LegendDanger","Smash (20 yd)"},{"LegendMove","Run out"}},
  {{"FrostBeast","Chillhowl"},{"LegendIce","Frozen ground"},{"LegendMove","Reposition"}}
}

guide.mapText={
  {"Opening spread","Keep 5+ yards apart","Start near the wall. Spread across the open floor and leave clear lanes for the group to run out."},
  {"Furious Smash","Red circle / 20 yards","Follow an open lane away from the boss. Get beyond 20 yards before Squall ends. Wait for impact."},
  {"Reposition","Blue / Frozen ground","Avoid the ice. Take Chillhowl to a clear spot along the wall, then spread again. The arrow shows one possible route."}
}
addon.chillhowl=guide
