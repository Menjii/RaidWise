local _,addon=...
local guide={
  title="Council of Thorns",npc=250085,icon="Peak6",raid="HYJAL SUMMIT   /   20 PLAYERS",
  hasMap=true,hintKey="Four tanks, one per boss",
  hints={
    {"Before the pull","Assign one tank per boss. Name a backup interrupt for Mave and reserve healers for Baelin and Starsong."},
    {"Positioning","Pull to separate corners. Keep ranged and healers near the center with sight of their tanks. Melee start on Sendariel."}
  },
  roles={
    {"Tank","Take your corner immediately. Check healer sight lines before pulling Baelin behind cover."},
    {"Healer","Cover your assigned tank from the center. Check that you can see around the pillar."},
    {"Melee","Start on Sendariel unless assigned to interrupt Mave. Leave a path out of the corner."},
    {"Ranged","Stay near the center so you can switch targets. Keep the route to each corner open."}
  },
  phases={
    {name="Mave",range="Mave Whisperwind",npc=250085,rows={
      {"Four bosses, one health pool","All four fight at once. Keep their 20-yard auras apart. The tabs describe simultaneous jobs. Mave's aura boosts nearby allies' damage."},
      {"Interrupt Tranquility","Stop every 1.5-second cast before it heals the council. Expect the first around ten seconds in and another roughly every twenty seconds."},
      {"Backup plan","A warrior tank can handle interrupts. Otherwise assign dedicated interrupters. Call for backup early if your interrupt is unavailable."}}},
    {name="Baelin",range="Baelin Ashleaf",npc=263143,rows={
      {"Break line of sight","Use a pillar to block Empowering Roar from reaching the other bosses. Keep your healer in sight. Baelin's aura reduces damage to nearby allies."},
      {"Cat form","Have a hunter remove Tiger's Fury with Tranquilizing Shot. Watch for bleeds and keep the tank stable."},
      {"Bear form","Maul hits hard about every six seconds. Assign a healer to bring the tank close to full before each hit."}}},
    {name="Starsong",range="Lady Starsong",npc=250083,rows={
      {"Moonfire","Dispel the tank immediately. The dispel leaves an arcane pool. Move out while keeping Starsong away from the others."},
      {"Mass Insect Swarm","Clear poison from ten players quickly. Assign shamans, druids and paladins to cover individual groups."},
      {"Starsurge","Starsong's aura increases Arcane and Nature damage taken. Top up the tank during the three-second Starsurge cast."}}},
    {name="Sendariel",range="Elder Sendariel",npc=250082,rows={
      {"Force of Nature","Pick up the Treants as they spawn. Let the tank establish threat, then cleave them down before the next wave."},
      {"Hurricane","Leave the storm immediately. It slows movement and hits every two seconds. Stay within healing range as you move."},
      {"Barkskin","The protected target takes 75% less damage for 30 seconds. Switch to unprotected Treants or another boss. Avoid standing in the healing reduction aura when possible."}}}
  },
  mapLegend={
    {{"ThornPillar","Pillar"},{"Focus","Selected boss"},{"HuntressMoon","Mave"}},
    {{"ThornPillar","Pillar"},{"Focus","Selected boss"},{"BearPaw","Baelin"}},
    {{"ThornPillar","Pillar"},{"Focus","Selected boss"},{"AstralStar","Starsong"},{"ShadowPool","Moonfire pool"}},
    {{"ThornPillar","Pillar"},{"Focus","Selected boss"},{"Peak1","Sendariel"},{"Sapling","Treant"}}
  },
  mapText={
    {"Mave Whisperwind","Gold / Interrupt","Stop every Tranquility. Keep the other bosses outside Mave's aura. Assign a backup before pulling."},
    {"Baelin Ashleaf","Stone / Example pillar","Block sight to the other bosses. Keep a healer in sight on Baelin's side of the pillar."},
    {"Lady Starsong","Violet / Moonfire pool","Dispel Moonfire. Leave the pool and stay in healing range of the tank."},
    {"Elder Sendariel","Green / Treants","Cleave Treants. Leave Hurricane. Switch away from Barkskin targets."}
  }
}
function guide.drawings(art,caption,pin,layers)
  local corners={
    {"Mave","HuntressMoon",75,90},{"Baelin","BearPaw",301,90},
    {"Starsong","AstralStar",75,283},{"Sendariel","Peak1",301,283}
  }
  for i,f in ipairs(layers) do
    art(f,"ThornCourt",188,188,376,"BACKGROUND")
    art(f,"ThornPillar",254,118,39)
    for n,p in ipairs(corners) do
      local name,symbol,x,y=unpack(p)
      if n==i then art(f,"Focus",x,y,56,"BORDER") end
      art(f,symbol,x,y,39)
      caption(f,x-56,y<188 and 30 or 330,112,name)
      local tx=x<188 and x-39 or x+39
      if n==3 and i==3 then
        art(f,"ShadowPool",tx,y,54,"BORDER")
        pin(f,1,x,y-46,21)
      else
        pin(f,1,tx,y,21)
      end
    end
    for _,p in ipairs({{124,133},{307,150},{121,231},{230,229}}) do pin(f,2,p[1],p[2],21) end
    for _,x in ipairs({121,161,201,241}) do
      pin(f,4,x,164,20)
      pin(f,4,x,197,20)
    end
    for _,p in ipairs({{256,255},{244,288},{267,317},{327,239}}) do pin(f,3,p[1],p[2],20) end
    if i==4 then
      for _,p in ipairs({{281,223},{301,219},{297,240}}) do art(f,"Sapling",p[1],p[2],18) end
    end
  end
end
addon.council=guide
