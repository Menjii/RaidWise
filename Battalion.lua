local _,addon=...
local vaelorian=250081
local guide={
  title="Time-Lost Battalion",npc=vaelorian,icon="Peak2",raid="HYJAL SUMMIT   /   20 PLAYERS",
  hasMap=true,hintKey="Keep ten yards apart",
  hints={
    {"Before the pull","Assign two tanks, magic dispels and curse removal. Agree who calls each target change."},
    {"Positioning","Pull Vaelorian toward the entrance. Spread out, leaving the edge clear for fire and the southwest open for adds."}
  },
  roles={
    {"Tank","Bring Vaelorian toward the entrance. The other tank picks up adds from the southwest and prepares for Basaltus."},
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
    {{"FelMask","Vaelorian"},{"StoneFist","Basaltus"},{"TacticArrow","Tank pickup"}},
    {{"FelMask","Vaelorian"},{"PowerPulse","Fel Kindling"},{"TrailFlame","Chaos Brand"}},
    {{"StoneFist","Basaltus"},{"BoulderLane","Boulder path"},{"TacticArrow","Dodge sideways"}},
    {{"AstralStar","Astraea"},{"PowerPulse","Arcane Bloom"}}
  },
  mapText={
    {"First handoff","Green / Vaelorian","At 50%, the free tank takes Basaltus. Keep hitting Vaelorian until he withdraws."},
    {"Fel Kindling","Red / Four dispels","Drop fire along the edge. Dispel Kindling immediately. Stay 10 yards apart during Chaotic Attack."},
    {"Boulder Toss","Orange / Throw path","Remove the curse immediately. Dodge sideways based on where Basaltus faces."},
    {"Arcane Bloom","Red / Isolated target","Move outside the group before a dispel. Unlike Fel Kindling, Bloom explodes when removed."}
  }
}
-- Each formation lists two tanks, six melee, four healers and eight ranged.
local opening={
  {188,310},{98,248},
  {149,263},{227,263},{149,228},{227,228},{171,202},{205,202},
  {85,179},{144,145},{232,145},{291,179},
  {53,116},{103,92},{158,70},{218,70},{273,92},{323,116},{51,230},{303,244}
}
local layouts={
  { -- First handoff. DPS are still on Vaelorian.
    {156,310},{283,104},
    {117,264},{195,264},{117,229},{195,229},{140,203},{172,203},
    {72,212},{103,141},{206,145},{283,207},
    {55,151},{79,89},{133,66},{190,79},{153,126},{244,179},{231,251},{316,254}
  },
  { -- The branded tank moves along the southern edge.
    {270,311},{83,235},
    {200,267},{276,260},{193,228},{270,215},{223,193},{303,184},
    {104,170},{162,147},{239,140},{316,121},
    {53,117},{108,95},{172,69},{239,70},{299,65},{57,181},{146,218},{140,278}
  },
  { -- Keep the projected boulder lane clear.
    {188,51},{77,222},
    {145,94},{231,94},{134,128},{242,128},{134,163},{242,163},
    {77,158},{132,253},{244,253},{299,158},
    {73,89},{303,89},{56,275},{90,308},{144,314},{232,314},{286,308},{299,222}
  },
  { -- Leave a gap on the right for the Bloom carrier.
    {144,67},{66,184},
    {105,110},{183,110},{105,145},{183,145},{127,171},{161,171},
    {76,237},{135,216},{193,216},{234,149},
    {54,112},{89,293},{150,309},{211,293},{249,249},{244,87},{190,260},{321,190}
  },
  opening
}
guide.startingMap=5
guide.mapLegend[5]={{"FelMask","Vaelorian"},{"TacticArrow","Incoming adds"}}
guide.mapText[5]={"Opening spread","","Bring Vaelorian toward the entrance. The other tank picks up adds from the southwest and prepares for Basaltus."}
local symbols={"FelMask","FelMask","StoneFist","AstralStar","FelMask"}
local burning={[19]=true,[8]=true,[9]=true,[16]=true}
function guide.drawings(art,caption,pin,layers)
  for i,f in ipairs(layers) do
    art(f,"TimeCourt",188,188,376,"BACKGROUND")
    if i==1 or i==2 or i==5 then caption(f,128,342,120,"ENTRANCE",13) end
    if i==1 then
      art(f,"StoneFist",283,145,40)
      art(f,"TacticArrow",240,104,42)
    elseif i==2 then
      for x=102,222,30 do art(f,"TrailFlame",x,311,23) end
    elseif i==3 then
      art(f,"BoulderLane",188,224,210,"BORDER")
      art(f,"TacticArrow",143,209,46):SetTexCoord(1,0,0,1)
      art(f,"TacticArrow",233,209,46)
    elseif i==5 then
      art(f,"TacticArrow",58,277,44)
    end
    local center=({{156,264},{238,260},{188,94},{144,110},{188,263}})[i]
    art(f,symbols[i],center[1],center[2],40)
    for n,p in ipairs(layouts[i]) do
      if (i==2 and burning[n]) or (i==4 and n==20) then
        art(f,"PowerPulse",p[1],p[2],i==2 and 52 or 74,"BORDER")
      end
      pin(f,n<=2 and 1 or n<=8 and 3 or n<=12 and 2 or 4,p[1],p[2],21)
    end
  end
end
addon.battalion=guide
