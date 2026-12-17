local _,addon=...
local guide={
  title="Elder Minderel",npc=253861,icon="Peak5",raid="HYJAL SUMMIT   /   20 PLAYERS",
  hasMap=true,hintKey="Cover both platforms",
  hints={
    {"Before the pull","Assign one tank to each side. Split healing between the tanks and Ala'ro. Plan who can remove poisons, diseases and curses."},
    {"Positioning","Keep the Huntresses apart. Melee start on Sylandris. Ranged cover both sides from the back."}
  },
  roles={
    {"Tank","Hold your Huntress on her own side. Move her off Lucent Beam and keep a clear kite route."},
    {"Healer","Keep healing over time on Ala'ro. Cover both tanks while bringing Ala'ro to full health."},
    {"Melee","Start on Sylandris. Leave space behind you to retreat when she channels."},
    {"Ranged","Split between the rear corners. Watch both platforms and save slows and stuns for the bear."}
  },
  phases={
    {name="Rescue",range="Phase 1 / Ala'ro",rows={
      {"Heal Ala'ro to full","Keep both tanks alive while restoring Ala'ro. At full health Ala'ro breaks Minderel's shield and phase two begins."},
      {"Separate the Huntresses","They grow stronger together. Tank one on each side and move off Lucent Beam. Start DPS on Sylandris."},
      {"Lunar Rage at 50%","Move away and switch to Aelandra. When she channels, finish Sylandris, then Aelandra. Tanks reclaim each Huntress after her 15-second channel."}}},
    {name="Adds",range="Both phases",rows={
      {"1. Druid of the Claw","Focus the bear immediately. The right tank kites while the raid slows and stuns it. A single hit can kill its target."},
      {"2. Druid of the Talon","Ranged cover both platforms. Kill the druids draining Ala'ro. In phase two they attack players, so tanks must collect them."},
      {"3. Blackthorne Sentinel","Tanks gather Sentinels for cleave. Clear them before they pile up. Resume damage on the main target between waves."}}},
    {name="Cyclone",range="Phase 2 / Minderel",rows={
      {"Faerie Fire","One tank holds Minderel and the other collects adds. Swap jobs on every Faerie Fire. Keep watching for the bear."},
      {"Dodge twice","Watch Minderel's facing during the two-second cast. Move sideways and stay clear until the cyclone travels back to him."},
      {"Crystalize and final push","Ala'ro can freeze enemies for ten seconds, increasing Fire damage taken by 25%. Around 20% boss health, control adds and focus Minderel."}}},
    {name="Dispels",range="Phase 2 / Prismatic Affliction",rows={
      {"Prismatic Affliction","Assign poison, disease and curse removal before pulling. Tanks and DPS help healers clear each wave."},
      {"Match the effect","Bloom is a poison. Wither is a disease. Enfeeble is a curse. Remove Enfeeble before its damage lands after ten seconds."},
      {"Moonfire","Heal all seven targets with direct heals and healing over time. Moonfire cannot be dispelled."}}}
  },
  mapLegend={
    {{"Alaro","Ala'ro (heal)"},{"HuntressMoon","Huntress"}},
    {{"Alaro","Ala'ro (heal)"},{"HuntressMoon","Huntress"}},
    {{"Peak5","Elder Minderel"},{"GaleRoute","Cyclone path"}},
    {{"Peak5","Elder Minderel"},{"Bloom","Poison"},{"Wither","Disease"},{"Enfeeble","Curse"}}
  },
  mapText={
    {"Rescue Ala'ro","Blue heart / Heal to full","Attack Sylandris first. At half health, leave Lunar Rage and switch sides. Keep the two Huntresses apart."},
    {"Add priority","Numbers / Kill order","Kite and kill the bear first. Ranged cover both Talon spawns. Gather Sentinels for cleave."},
    {"Cyclone","Gold / Out and back","Dodge across the lane during the cast. Wait for the return before stepping back in."},
    {"Prismatic Affliction","Example targets","Dispel by type. Heal Moonfire separately."}
  }
}
function guide.drawings(art,caption,pin,layers)
  for i,f in ipairs(layers) do
    art(f,"TwinGrove",188,188,376,"BACKGROUND")
    if i<=2 then
      art(f,"Alaro",188,211,37)
      caption(f,148,235,80,"Ala'ro")
      for _,x in ipairs({96,280}) do
        art(f,"HuntressMoon",x,114,34)
        pin(f,1,x,76,21)
        for dx=-19,19,38 do pin(f,2,x+dx,235,21) end
        for dx=-54,54,36 do pin(f,4,x+dx,290,20) end
      end
      if i==1 then
        caption(f,45,38,102,"Sylandris")
        caption(f,229,38,102,"Aelandra")
        for j=0,5 do pin(f,3,60+36*(j%3),152+34*math.floor(j/3),20) end
      else
        caption(f,210,39,140,"1. Claw")
        caption(f,30,149,130,"2. Talon")
        caption(f,216,149,130,"2. Talon")
        caption(f,134,91,108,"3. Sentinel")
        for j=0,5 do pin(f,3,102+35*j,185,20) end
      end
    else
      art(f,"Peak5",188,116,42)
      if i==3 then art(f,"GaleRoute",188,232,187,"BORDER") end
      for _,side in ipairs({-1,1}) do
        local function place(role,dx,y,marker)
          local x=188+side*dx
          if i==4 and marker then art(f,marker,x,y,40,"BORDER") end
          pin(f,role,x,y,20)
        end
        place(1,38,78)
        place(3,47,146,"Bloom")
        place(3,87,166)
        place(3,47,191,"Wither")
        place(2,122,218,"Enfeeble")
        place(2,62,239)
        place(4,132,279,"Bloom")
        place(4,85,293,"Wither")
        place(4,40,306,"Enfeeble")
        place(4,135,125)
      end
    end
  end
end
addon.minderel=guide
