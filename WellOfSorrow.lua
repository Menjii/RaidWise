local _,addon=...
local guide={
  title="Well of Sorrow",npc=259866,raid="BARROW DEEPS   /   10 PLAYERS",
  hasMap=true,mapKey="well",hintKey="Keep melee covered",
  hints={
    {"Before the pull","Try one tank, two healers and seven DPS. Agree on three separate drop spots and a caller for the final push."},
    {"Positioning","Spread around the well. Keep someone in melee range at all times and leave clear paths to the outer edge."}
  },
  roles={
    {"Tank","Stay at the rim of the well. Choose a melee player to cover you if you need to move."},
    {"Healer","Split across the room. Keep the tank in reach and agree on a rotation for raid cooldowns."},
    {"Melee","Take separate spots around the rim. Check who is staying in before you step away."},
    {"Ranged","Claim a free lane on the outside. Leave room on either side and stay in healing range."}
  },
  phases={
    {name="1 - Setup",range="Melee coverage",rows={
      {"Violent Swell","The well stays in place. If nobody is in melee range, it repeatedly casts Violent Swell. Call for coverage before moving out."},
      {"Hydraulic Press","Use mitigation for the heavy tank hit. Healers should top the tank up before it lands."},
      {"Merciless Flood","Expect raid-wide Frost damage. Rotate healing cooldowns and check players on the far edge."}}},
    {name="2 - Power",range="Power Overwhelming",rows={
      {"Three random targets","Power Overwhelming grants 3% haste per stack and removes resource costs. Use the extra speed while healing allows."},
      {"Move apart","Each target pulses increasing damage to allies within 8 yards. Stay more than 8 yards from everyone, including other targets."},
      {"Keep contact","If melee players need to spread, use opposite sides of the rim. Keep at least one player in melee range."}}},
    {name="3 - Tears",range="Corrupted Tears",rows={
      {"Pick up all three","The tank gathers three Corrupted Tears. Cleave them down while a melee player covers the well."},
      {"Separate the kills","Move the survivors after each kill. Each Tear leaves a green pool. Keep all three pools separate."},
      {"Save the pools","Each pool clears one player's Power Overwhelming on contact and disappears. Avoid walking through one by accident."}}},
    {name="4 - Burn",range="Four-minute enrage",rows={
      {"Keep or clear","Ask healers how much damage they can handle. Keep the haste while safe. If pulses become dangerous, call a free pool and step into it."},
      {"One player per pool","Use separate pools to clear the buff and its stacks. Stay spread until your buff is gone."},
      {"Final push","Beat the four-minute enrage. Keep Power only if healers can sustain it through the kill. Maintain melee coverage throughout."}}}
  }
}
guide.mapLegend={
  {{"LegendWell","Well of Sorrow"}},
  {{"LegendWell","Well of Sorrow"},{"PowerPulse","Pulse (8 yd)"}},
  {{"LegendWell","Well of Sorrow"},{"CorruptTear","Corrupted Tear"}},
  {{"LegendWell","Well of Sorrow"},{"PowerPulse","Pulse (8 yd)"},{"CleansePool","Single-use pool"}}
}

guide.mapText={
  {"Opening spread","Stay in melee","Keep one player at the rim to prevent Violent Swell. Prepare for tank hits and raid damage."},
  {"Power targets","Red / 8-yard pulse","Three example targets. Stay more than 8 yards from every ally while empowered."},
  {"Separate kills","Drops / Corrupted Tears","Kill one Tear at a time. Move the others between kills so their pools stay separate."},
  {"Reset or burn","Green / Single use","Keep haste while safe. If damage gets too high, step into a free pool to clear your stacks."}
}
function guide.drawings(art,caption,pin,layers)
  local group={{1,188,135},{3,135,188},{3,241,188},{3,188,241},
    {2,78,129},{2,298,129},{4,99,270},{4,277,270},{4,188,62},{4,188,311}}
  local drops={{133,105},{188,99},{243,105}}
  for i,f in ipairs(layers) do
    art(f,"Moonwell",188,188,376,"BACKGROUND")
    if i==2 or i==4 then
      for _,index in ipairs({7,8,9}) do
        local p=group[index]
        art(f,"PowerPulse",p[2],p[3],84,"BORDER")
      end
    end
    if i>=3 then
      for _,p in ipairs(drops) do
        art(f,i==3 and "CorruptTear" or "CleansePool",p[1],p[2],35,"ARTWORK")
      end
    end
    for _,p in ipairs(group) do pin(f,p[1],p[2],p[3],26) end
    caption(f,95,342,186,"WELL OF SORROW",13)
  end
end
addon.well=guide
