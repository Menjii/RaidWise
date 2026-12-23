local _,addon=...
local guide={
  title="Old Gloomlurker",npc=250070,icon="Peak3",raid="HYJAL SUMMIT   /   20 PLAYERS",
  hasMap=true,hintKey="Agree on four landmarks",
  hints={
    {"Before the pull","Mark the perimeter and agree on short calls for each side. The numbers here are examples."},
    {"Positioning","Start close to melee in the center. Stay together between searches so the mist does not cut you off."}
  },
  roles={
    {"Tank","Start together at the center. Keep a clear path behind you and be ready to taunt."},
    {"Healer","Stay near your assigned group. Check who is still in sight before moving."},
    {"Melee","Stay near the boss until Beseech the Mists. Search your side and ping the ground beside the Horror."},
    {"Ranged","Start just behind melee. Fan out only when the search begins. Keep your healer in sight."}
  },
  phases={
    {name="Setup",range="Unnerving Mist",rows={
      {"Limited visibility","Unnerving Mist hides allies and enemies at 23 yards or more throughout the fight. Agree on perimeter markers before pulling."},
      {"One phase","Keep most of the raid near melee between searches. Tanks stay central. Watch for knockback and raid damage even while searching."},
      {"Gruesome Wail","Expect physical damage within 30 yards about every 15-20 seconds. Top up nearby players before leaving the center."}}},
    {name="Swap",range="Mournful Blow",rows={
      {"Knockback","Mournful Blow launches the active tank away and clears that tank's threat. Keep the second tank close to the boss."},
      {"Taunt immediately","The second tank taunts on impact. The displaced tank returns and prepares to take the next hit."},
      {"Healing","Keep two healers with the tanks. Watch for the displaced tank crossing the visibility limit."}}},
    {name="Search",range="Beseech the Mists",rows={
      {"Find the Horror","Expect the first summon about 30 seconds in, then roughly every 45 seconds. Search within 50 yards of the boss."},
      {"Travel together","On Beseech the Mists, fan out in all directions. Leave two healers with the tanks. The rest follow DPS. Stay in sight of a teammate."},
      {"Call the nearest marker","Ping the ground beside the Horror and call the nearest marker. A ground ping can be easier to spot in the mist than a ping on the add. DPS and their healers converge there."}}},
    {name="Horror",range="Mist-Forgotten Horror",rows={
      {"Separate the enemies","Renewing Fog heals the Horror near Old Gloomlurker. Move the boss away from the call. The Horror needs no tank."},
      {"Kill the Horror first","Writhing Agony hits the whole raid every two seconds until the Horror dies. Save healing for overlaps with Gruesome Wail."},
      {"Regroup","Return to the center with your healers. Check who has threat before the next Mournful Blow."}}}
  },
  mapLegend={
    {{"Peak3","Old Gloomlurker"},{"MistPost","Raid marker"}},
    {{"Peak3","Old Gloomlurker"},{"MistPost","Raid marker"},{"MistPush","Knockback"}},
    {{"Peak3","Old Gloomlurker"},{"MistPost","Raid marker"}},
    {{"Peak3","Old Gloomlurker"},{"MistPost","Raid marker"},{"MistHorror","Horror"},{"GroundPing","Ground ping"}}
  },
  mapText={
    {"Opening positions","Gold / Example markers","Stay close to melee between searches. At about 23 yards the mist hides allies and enemies."},
    {"Mournful Blow","Arrow / Knockback","The displaced tank loses threat. The tank beside the boss taunts immediately."},
    {"Search parties","Two healers stay","Search all around the boss. Two healers stay with the tanks. Ping the ground beside the Horror."},
    {"Horror at 2","Purple / Example spawn","Ping beside the Horror and call 2. DPS go to 2. Tanks pull the boss toward 4."}
  }
}
-- Example search positions around the full perimeter.
local sectors={
  {{142,67},{115,89},{235,67},{262,89}},
  {{283,149},{311,170},{311,205},{283,226}},
  {{142,309},{115,287},{235,309},{262,287}},
  {{93,149},{65,170},{65,205},{93,226}}
}
-- Two healers travel with DPS. The first six positions are melee.
local close={{-32,14},{32,14},{-45,-11},{45,-11},{-14,38},{14,38},
  {-68,15},{68,15},{-48,46},{48,46},{-45,76},{-15,76},{15,76},{45,76},
  {-76,49},{76,49}}
function guide.drawings(art,caption,pin,layers)
  local posts={{188,25},{350,188},{188,351},{26,188}}
  for i,f in ipairs(layers) do
    art(f,"MistFen",188,188,376,"BACKGROUND")
    art(f,"MistVeil",188,188,376,"BORDER")
    for n,p in ipairs(posts) do
      art(f,"MistPost",p[1],p[2],33)
      caption(f,p[1]-12,p[2]-7,24,tostring(n),13)
    end
    local x=i==4 and 93 or 188
    art(f,"Peak3",x,171,42)
    if i==2 then art(f,"MistPush",x,111,41,"BORDER") end
    pin(f,1,x,i==2 and 69 or 130,20)
    pin(f,1,x+33,132,20)
    for _,side in ipairs({-1,1}) do pin(f,2,x+side*64,126,20) end
    if i==3 then
      for j,sector in ipairs(sectors) do
        for n,p in ipairs(sector) do
          local role=n==1 and 3 or n==2 and (j%2==0 and 2 or 3) or 4
          pin(f,role,p[1],p[2],20)
        end
      end
    else
      local cx=i==4 and 240 or x
      if i==4 then
        art(f,"MistHorror",cx,171,40)
        art(f,"GroundPing",cx+34,117,36)
      end
      for n,p in ipairs(close) do
        pin(f,n<=6 and 3 or n<=14 and 4 or 2,cx+p[1],171+p[2],20)
      end
    end
  end
end
addon.gloomlurker=guide
