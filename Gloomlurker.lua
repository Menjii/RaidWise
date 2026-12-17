local _,addon=...
local guide={
  title="Old Gloomlurker",npc=250070,icon="Peak3",raid="HYJAL SUMMIT   /   20 PLAYERS",
  hasMap=true,hintKey="Agree on four landmarks",
  hints={
    {"Before the pull","Mark the perimeter and agree on short calls for each side. The numbers here are examples."},
    {"Positioning","Start in the middle. Pick two healers to stay with the tanks and two to travel with DPS."}
  },
  roles={
    {"Tank","Start together at the center. Keep a clear path behind you and be ready to taunt."},
    {"Healer","Stay near your assigned group. Check who is still in sight before moving."},
    {"Melee","Pick a side to check with your group. Remember the nearest marker for the return trip."},
    {"Ranged","Agree on search directions. Stay close enough to see your assigned healer."}
  },
  phases={
    {name="Setup",range="Unnerving Mist",rows={
      {"Limited visibility","Unnerving Mist hides allies and enemies at 23 yards or more throughout the fight. Agree on perimeter markers before pulling."},
      {"One phase","Keep the boss near the middle between searches. The tank swap and raid damage can happen during a search too."},
      {"Gruesome Wail","Expect physical damage within 30 yards about every 15-20 seconds. Top up nearby players before leaving the center."}}},
    {name="Swap",range="Mournful Blow",rows={
      {"Knockback","Mournful Blow launches the active tank away and clears that tank's threat. Keep the second tank close to the boss."},
      {"Taunt immediately","The second tank taunts on impact. The displaced tank returns and prepares to take the next hit."},
      {"Healing","Keep two healers with the tanks. Watch for the displaced tank crossing the visibility limit."}}},
    {name="Search",range="Beseech the Mists",rows={
      {"Find the Horror","Expect the first summon about 30 seconds in, then roughly every 45 seconds. Search within 50 yards of the boss."},
      {"Travel together","DPS search with two healers while both tanks and the other healers stay on the boss. The map shows two example search groups."},
      {"Call the nearest marker","As soon as someone spots the Mist-Forgotten Horror, call its side. All DPS converge with their healers."}}},
    {name="Horror",range="Mist-Forgotten Horror",rows={
      {"Separate the enemies","Renewing Fog heals the Horror near Old Gloomlurker. Move the boss away from the call. The Horror needs no tank."},
      {"Kill the Horror first","Writhing Agony hits the whole raid every two seconds until the Horror dies. Save healing for overlaps with Gruesome Wail."},
      {"Regroup","Return to the center with your healers. Check who has threat before the next Mournful Blow."}}}
  },
  mapLegend={
    {{"Peak3","Old Gloomlurker"},{"MistPost","Raid marker"}},
    {{"Peak3","Old Gloomlurker"},{"MistPost","Raid marker"},{"MistPush","Knockback"}},
    {{"Peak3","Old Gloomlurker"},{"MistPost","Raid marker"}},
    {{"Peak3","Old Gloomlurker"},{"MistPost","Raid marker"},{"MistHorror","Horror"}}
  },
  mapText={
    {"Opening positions","Gold / Example markers","Start in the center. Agree on numbers before the pull. The mist hides units at 23 yards or more."},
    {"Mournful Blow","Arrow / Knockback","The displaced tank loses threat. The tank beside the boss taunts immediately."},
    {"Search parties","Two healers stay","Leave two healers behind. Send one per group. Check the perimeter and call the nearest marker."},
    {"Horror at 2","Purple / Example spawn","DPS converge at 2 with two healers. Tanks move the boss toward 4 to stop the Horror healing."}
  }
}
function guide.drawings(art,caption,pin,layers)
  local posts={{188,25},{350,188},{188,351},{26,188}}
  for i,f in ipairs(layers) do
    art(f,"MistFen",188,188,376,"BACKGROUND")
    for n,p in ipairs(posts) do
      art(f,"MistPost",p[1],p[2],33)
      caption(f,p[1]-12,p[2]-7,24,tostring(n),13)
    end
    local x=i==4 and 96 or 188
    art(f,"Peak3",x,165,42)
    if i==2 then art(f,"MistPush",x,105,38,"BORDER") end
    pin(f,1,x,i==2 and 68 or 120,21)
    pin(f,1,x+37,139,21)
    pin(f,2,x-39,190,21)
    pin(f,2,x+39,190,21)
    if i==4 then art(f,"MistHorror",266,165,40) end
    for _,side in ipairs({-1,1}) do
      local cx=i==4 and 266 or 188
      local dx=i==3 and 112 or 44
      local cy=i==3 and 175 or 225
      local group=cx+side*dx
      pin(f,2,group,cy+35,21)
      for j=-1,1 do pin(f,3,group+side*j*28,cy,20) end
      for j=-1,1 do pin(f,4,group+side*j*30,cy+70,20) end
      pin(f,4,group+side*33,cy+35,20)
    end
  end
end
addon.gloomlurker=guide
