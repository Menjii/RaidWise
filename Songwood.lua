local _,addon=...
local guide={
  title="Del'lynar Songwood",npc=259911,raid="BARROW DEEPS   /   10 PLAYERS",
  preview=true,hasMap=true,mapKey="songwood",hintKey="Example spread",
  hints={
    {"Before the pull","Agree on an intercept order and backups. Call out if you cannot take your turn."},
    {"Positioning","Leave room to spread and keep a clear lane to the current target."}
  },
  roles={
    {"Tank","Keep a clear approach to your position. Call out before changing sides."},
    {"Healer","Split healing coverage across the room. Keep assigned interceptors in range."},
    {"Melee","Know your place in the rotation. Leave the center lane free until your turn."},
    {"Ranged","Leave space on both sides. Pick a clear spot to move to if marked."}
  },
  phases={
    {name="Setup",range="Setup",rows={
      {"Example formation","The map illustrates one possible formation. The tabs describe individual abilities, not a confirmed sequence."},
      {"Combat log notes","Arcane Orb caused the most recorded raid damage in the sampled kills. Review the intercept order and backups before pulling."},
      {"Time Stop","The spell stuns all players for 12 seconds. Its timing and the role of Open Portal are unconfirmed."}}},
    {name="Tempest",range="Runic Tempest",rows={
      {"Runic Tempest","The marked player damages nearby allies for 12 seconds. Keep more than 5 yards between the carrier and everyone else."},
      {"Make room","If marked, move toward open ground. If a teammate is marked, clear their path and avoid following them."}}},
    {name="Orb",range="Arcane Orb",rows={
      {"Four charges","The orb tracks the original target. On arrival, the raid takes damage for every charge left."},
      {"Example rotation","Three different players intercept in order. Each hit removes one charge, down to a minimum of one. Keep everyone else out of the lane."},
      {"Arcane Vulnerability","Interceptors and the original target take 500% more Arcane Orb damage for 30 seconds. Call for a backup while vulnerable."}}},
    {name="Advance",range="Inexorable Advance",rows={
      {"Inexorable Advance","Del'lynar and his images blink across the room. Stay more than 10 yards from each of them during the blasts."},
      {"Overflowing Mana","Pools left behind deal damage every half second for 6 seconds. Wait for them to disappear before crossing."},
      {"Astral Presence","Images are immune to damage. Look for the real boss before resuming attacks."}}}
  }
}
guide.mapLegend={
  {{"Songwood","Del'lynar"}},
  {{"Songwood","Del'lynar"},{"PowerPulse","Tempest (5 yd)"}},
  {{"Songwood","Del'lynar"},{"Focus","Intercept order"}},
  {{"Songwood","Del'lynar"},{"EchoMage","Mirror image"},{"PowerPulse","Blast (10 yd)"},{"ManaPool","Mana pool"}}
}

guide.mapText={
  {"Example spread","Prepare backups","Plan an intercept rotation. These examples show individual abilities in no fixed order."},
  {"Runic Tempest","Red / 5 yards","Keep more than 5 yards from the marked player for 12 seconds. Any role may need room."},
  {"Arcane Orb","Gold / Interceptors","Three different players reduce 4 charges to 1. Avoid repeat hits for 30 seconds. The tank is the example target."},
  {"Inexorable Advance","Purple / Mana pools","Stay over 10 yards away. Wait 6 seconds for pools to fade."}
}
function guide.drawings(art,caption,pin,layers)
  local spread={{1,188,51},{3,151,117},{3,225,117},{3,188,146},{2,90,183},{2,286,183},
    {4,65,257},{4,145,294},{4,231,294},{4,311,257}}
  local orb={{1,188,320},{3,188,154},{3,188,205},{3,188,256},{2,90,183},{2,286,183},
    {4,65,257},{4,130,294},{4,246,294},{4,311,257}}
  local safe={{1,188,235},{3,122,235},{3,254,235},{3,188,285},{2,66,253},{2,310,253},
    {4,92,316},{4,143,316},{4,233,316},{4,284,316}}
  for i,f in ipairs(layers) do
    art(f,"ArcaneHall",188,188,376,"BACKGROUND")
    art(f,"Songwood",188,i==3 and 77 or 95,40)
    local group=spread
    if i==2 then
      art(f,"PowerPulse",311,257,82,"BORDER")
    elseif i==3 then
      group=orb
      art(f,"OrbRoute",188,188,376,"BORDER")
      for n=1,3 do caption(f,143,95+n*51,28,tostring(n),15) end
    elseif i==4 then
      group=safe
      for _,x in ipairs({83,188,293}) do
        if x~=188 then art(f,"EchoMage",x,95,40) end
        art(f,"PowerPulse",x,95,104,"BORDER")
        art(f,"ManaPool",x,169,52,"BORDER")
      end
    end
    for _,p in ipairs(group) do pin(f,p[1],p[2],p[3],26) end
  end
end
addon.songwood=guide
