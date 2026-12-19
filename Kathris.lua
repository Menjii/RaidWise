local _,addon=...
local guide={
  title="Kathris the Haunted",short="Kathris",npc=250077,icon="Peak4",
  raid="HYJAL SUMMIT   /   20 PLAYERS",hasMap=true,hintKey="Keep an exit open",
  hints={
    {"Before the pull","Assign interrupts, curse removal and a stun order. Pick a distant side for marked players."},
    {"Positioning","Keep a clear route to the chosen edge. Agree on a backup if the floor becomes unsafe."}
  },
  roles={
    {"Tank","Start together. Swap after each Shrouding Bolt and call for healing before the next cast."},
    {"Healer","Split coverage with the other healers. Keep the tanks and the chosen edge in range."},
    {"Melee","Rotate interrupts on Shriek. Be ready to step away from the center."},
    {"Ranged","Keep the exit clear. Save burst damage and stuns for ghosts."}
  },
  phases={
    {name="Main",range="Main phase",rows={
      {"Shriek and Haunt","Interrupt the two-second Shriek or the raid takes damage and loses spellcasting for six seconds. Heal through Haunt pulses."},
      {"Tortured Mind","Remove all seven curses within 12 seconds. Anyone still cursed when the timer ends becomes mind controlled."},
      {"Shrouding Bolt","Swap tanks after every cast. A second hit within 25 seconds deals double damage. Return to these jobs after each wave."}}},
    {name="30%",range="Five targets",rows={
      {"Soul Tether","Kathris moves to the center. Step away to avoid fear. Five players get Soul Rip. Run toward the agreed edge with gaps between runners."},
      {"Five seconds to move","Soul Rip hurts nearby allies. When it ends, each runner leaves a pool and a ghost. Step clear of the pools."},
      {"Stop the ghosts","Stun and kill them before they reach Kathris. Slows do not work. Each arrival hurts the raid and makes the next hit worse."}}},
    {name="20%",range="Eight targets",rows={
      {"Eight runners","Leave the center before Soul Tether finishes. Check for pools and call a clear edge. Spread the eight marked players loosely in two rows."},
      {"Control the wave","After five seconds, leave the pools. Chain stuns and hit the ghosts together. Finish any ghost closest to Kathris first."},
      {"Soul Vigor","Each ghost spawned adds 2% Shadow damage to Kathris. After the first two waves the total bonus is 26%. Prepare tank cooldowns."}}},
    {name="10%",range="Ten targets",rows={
      {"Final Soul Tether","Back away from the center. Ten players have five seconds to reach the edge. Leave enough room to avoid hitting one another."},
      {"Clear the wave","Move out of the pools. Use remaining stuns and burst damage on the ghosts. Kill stragglers before turning back to Kathris."},
      {"Optional boss burn","Only on the raid leader's call, focus Kathris instead. Still drop far away and stun the ghosts to buy time."}}}
  },
  mapLegend={
    {{"Peak4","Kathris"}},
    {{"Peak4","Kathris"},{"SoulRip","Soul Rip target"},{"SoulPath","Ghost path"}},
    {{"Peak4","Kathris"},{"SoulRip","Soul Rip target"},{"SoulPath","Ghost path"}},
    {{"Peak4","Kathris"},{"SoulRip","Soul Rip target"},{"SoulPath","Ghost path"}}
  },
  mapText={
    {"Opening positions","Gold / Kathris","Keep the lower side open for runners. Assign a backup interrupt and split curse removal."},
    {"Five runners","Violet / Soul Rip","Run far from the center. Leave gaps. The arrow shows where ghosts travel after five seconds."},
    {"Eight runners","Violet / Soul Rip","Use two loose rows on a clear side. Leave the pools and stun ghosts moving toward Kathris."},
    {"Ten runners","Violet / Soul Rip","Use the full width of the drop area. Chain stuns and focus the nearest ghosts first."}
  }
}

-- Each pair of rows illustrates one possible set of targets, not fixed assignments.
local waves={0,5,8,10}
local runners={3,4,2,4,3,4,3,2,3,4}
function guide.drawings(art,caption,pin,layers)
  for i,f in ipairs(layers) do
    art(f,"HauntedCourt",188,188,376,"BACKGROUND")
    art(f,"Peak4",188,188,42)
    if i==1 then
      pin(f,1,168,143,22)
      pin(f,1,208,143,22)
      for _,side in ipairs({-1,1}) do
        for j=0,2 do pin(f,3,188+side*(50-31*j/2),188+j*23,21) end
        for j=0,1 do pin(f,2,188+side*90,151+j*76,22) end
        for j=0,3 do pin(f,4,188+side*132,112+51*j,22) end
      end
    else
      local count=waves[i]
      local left={2,4,6,8}
      local width=count==8 and 4 or 5
      art(f,"SoulPath",188,241,46)
      for j=1,count do
        local role=runners[j]
        left[role]=left[role]-1
        local x=188+((j-1)%width-(width-1)/2)*54
        local y=j<=width and 333 or 283
        art(f,"SoulRip",x,y,46,"BORDER")
        pin(f,role,x,y,21)
      end
      local n=0
      for role,total in ipairs(left) do
        for j=1,total do
          local angle=math.rad(150+240*n/(19-count))
          pin(f,role,188+126*math.cos(angle),188+126*math.sin(angle),21)
          n=n+1
        end
      end
    end
  end
end
addon.kathris=guide
