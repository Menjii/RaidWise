local _,addon=...
local guide={
  title="Umbrinoth",npc=259913,icon="FelMask",raid="BARROW DEEPS   /   10 PLAYERS",
  preview=true,hasMap=true,mapKey="umbrinoth",hintKey="Infernal Slash",
  hints={
    {"Hidden encounter","After defeating Sonya, target her body and cast a resurrection spell. Wait for her to open the door."},
    {"Before the pull","Assign a dispeller and a backup. Bring fire protection. Pick separate exits for the two marks."}
  },
  roles={
    {"Tank","Hold the boss still. Face the assigned group so they share Infernal Slash with you."},
    {"Healer","Watch Doom. Dispel only once the player is isolated, before the ten seconds are up."},
    {"Melee","Share the frontal with your group. Leave a path out on either side."},
    {"Ranged","Stay close enough to share the frontal. Switch to Fel Imps before they reach the group."}
  },
  phases={
    {name="Setup",range="Infernal Slash",rows={
      {"Hidden encounter","After defeating Sonya, target her body and cast a resurrection spell. Wait for her to open the door."},
      {"Infernal Slash","Split the frontal hit among nearby players. Each hit makes the next Slash hurt 50% more. Top up the group between hits."}}},
    {name="Marks",range="Marks of the Legion",rows={
      {"Mark of Doom","Get more than 3 yards from everyone and call for a dispel. The dispel explodes. If Doom expires after 10 seconds, you die."},
      {"Mark of Chaos","Move away from the stack along the edge. Leave flames behind you and keep the Infernal that appears on expiry away from allies."}}},
    {name="Adds",range="Nether Tear",rows={
      {"Nether Tear","A portal spawns Fel Imps. Focus them early. Stay over 10 yards from their blink explosions."},
      {"Rain of Chaos","Leave the fire immediately. It lasts six seconds and hits twice per second. Regroup on clear ground."}}}
  },
  mapLegend={
    {{"FelMask","Umbrinoth"}},
    {{"FelMask","Umbrinoth"},{"Focus","Mark of Doom"},{"TotemFire","Mark of Chaos"}},
    {{"FelMask","Umbrinoth"},{"ShadowPool","Nether Tear"},{"PowerPulse","Rain of Chaos"}}
  },
  mapText={
    {"Infernal Slash","","Share the frontal. Leave both sides clear for marked players."},
    {"Marks of the Legion","","Doom: move out, then dispel within 10 seconds. Chaos: trail fire away from the group."},
    {"Nether Tear","","Dodge the rain and kill imps before they blink into the group."}
  }
}

function guide.drawings(art,caption,pin,layers)
  local group={{1,188,158},{3,154,182},{3,188,193},{3,222,182},
    {4,138,219},{2,171,229},{2,205,229},{4,238,219},{4,159,263},{4,217,263}}
  for i,f in ipairs(layers) do
    art(f,"WardenHall",188,188,376,"BACKGROUND")
    art(f,"FelMask",188,102,50)
    for n,p in ipairs(group) do
      if i~=2 or n<=8 then pin(f,p[1],p[2],p[3],26) end
    end
    if i==2 then
      pin(f,4,70,234,26)
      art(f,"Focus",70,234,47)
      pin(f,4,306,234,26)
      art(f,"TotemFire",306,193,32)
      art(f,"TotemFire",306,154,26)
    elseif i==3 then
      art(f,"ShadowPool",83,119,70,"BORDER")
      art(f,"PowerPulse",297,202,78,"BORDER")
    end
  end
end
addon.umbrinoth=guide
