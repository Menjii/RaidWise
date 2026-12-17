local _,addon=...
local vaelorian=250081
local guide={
  title="Time-Lost Battalion",npc=vaelorian,icon="Peak2",raid="HYJAL SUMMIT   /   20 PLAYERS",
  hasMap=true,hintKey="Keep ten yards apart",
  hints={
    {"Before the pull","Assign two tanks, magic dispels and curse removal. Agree who calls each target change."},
    {"Positioning","Spread across the courtyard. Keep the edges clear for movement and watch the southwest approach."}
  },
  roles={
    {"Tank","One tank starts on the boss. The other gathers adds and watches for the next boss."},
    {"Healer","Split magic dispels by group. Keep both tanks in range during handoffs."},
    {"Melee","Leave space around the tank. Wait for the switch call and check your escape route."},
    {"Ranged","Watch for adds from the southwest. Focus them once the tank has control."}
  },
  phases={
    {name="Rotation",range="Two rounds",rows={
      {"Vaelorian, then Basaltus, then Astraea","Repeat this order twice. The free tank gathers adds for cleave and picks up each incoming boss. Give Basaltus to your toughest tank."},
      {"First round","At 50% health the next boss joins. Keep attacking the old boss until it withdraws at 40%. Astraea hands back to Vaelorian."},
      {"Second round","The next boss joins at 10%. Finish the current target before switching. Kill all three to win."}}},
    {name="Vaelorian",icon="FelMask",range="Fel Kindling",rows={
      {"Chaos Brand","The branded tank keeps moving for eight seconds. Leave fire along the edge, away from the raid."},
      {"Fel Kindling","Four players burn nearby allies. Dispel all four promptly and stay at least ten yards apart."},
      {"Metamorphosis","Stay spread for ten seconds of Chaotic Attack. Threat resets when Vaelorian changes back. Taunt immediately."}}},
    {name="Basaltus",npc=250080,icon="StoneFist",range="Boulder Toss",rows={
      {"Curse of the Mountain","A curse pins one player in place. Mages and druids should remove it immediately so the target can dodge."},
      {"Boulder Toss","Check which way Basaltus faces. Step sideways out of the path. The diagram shows one possible direction."},
      {"Avalanche Wave","Expect a raid-wide knock-up. Check your footing as you land and keep watching for the next throw."}}},
    {name="Astraea",npc=261790,icon="AstralStar",range="Arcane Bloom",rows={
      {"Arcane Bloom","Move clear of allies before calling for a dispel. The explosion hits nearby players and launches the target even if the debuff expires naturally."},
      {"Prismatic Aegis","Break the shield quickly. Dodge arcane orbs and heal the raid through repeated pulses until the shield falls."},
      {"Phasic Rend","Watch the tank's stacking damage. Prepare for a raid-wide hit when the debuff ends."}}}
  },
  mapLegend={
    {{"FelMask","Vaelorian"}},
    {{"FelMask","Vaelorian"},{"PowerPulse","Fel Kindling"}},
    {{"StoneFist","Basaltus"},{"BoulderLane","Boulder path"}},
    {{"AstralStar","Astraea"},{"PowerPulse","Arcane Bloom"}}
  },
  mapText={
    {"Opening spread","Green / Vaelorian","The spare tank covers the southwest. On the first round, pick up the next boss at 50% and switch DPS at 40%."},
    {"Fel Kindling","Red / Four dispels","Dispel marked players immediately. Keep ten yards apart through Chaotic Attack."},
    {"Boulder Toss","Orange / Throw path","Remove the curse immediately. Dodge sideways based on where Basaltus faces."},
    {"Arcane Bloom","Red / Isolated target","Move outside the group before a dispel. Unlike Fel Kindling, Bloom explodes when removed."}
  }
}
function guide.drawings(art,caption,pin,layers)
  local team={
    {1,188,61},{1,66,235},
    {3,134,102},{3,242,102},{3,117,155},{3,259,155},{3,161,190},{3,215,190},
    {2,67,180},{2,133,239},{2,243,239},{2,309,180},
    {4,65,112},{4,311,112},{4,71,297},{4,127,302},{4,161,266},{4,215,266},{4,249,302},{4,305,297}
  }
  local symbols={"FelMask","FelMask","StoneFist","AstralStar"}
  local burning={[3]=true,[8]=true,[12]=true,[16]=true}
  for i,f in ipairs(layers) do
    art(f,"TimeCourt",188,188,376,"BACKGROUND")
    art(f,symbols[i],188,115,43)
    if i==3 then art(f,"BoulderLane",188,223,210,"BORDER") end
    for n,p in ipairs(team) do
      local role,x,y=unpack(p)
      if i==3 and (n==7 or n==17) then x=x-13 end
      if i==3 and (n==8 or n==18) then x=x+13 end
      if i==2 and burning[n] then art(f,"PowerPulse",x,y,56,"BORDER") end
      if i==4 and n==20 then
        x,y=320,60
        art(f,"PowerPulse",x,y,75,"BORDER")
      end
      pin(f,role,x,y,22)
    end
  end
end
addon.battalion=guide
