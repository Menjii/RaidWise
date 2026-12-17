local _,addon=...
local boss={"Peak11","Anara"}
local lunar={"MoonBurst","Collapsing Star"}
local guide={
  title="Anara Chillwind",npc=249787,icon="Peak11",raid="HYJAL SUMMIT   /   20 PLAYERS",
  hasMap=true,startingMap=5,
  hints={
    {"Before the pull","Locate the bridge. Agree on a movement leader, a drop area behind the group and a separate spot for tank dispels."},
    {"Positioning","Start to the right of the bridge. Tanks hold the edge of the inner ring. Everyone else groups loosely on the outside."}
  },
  roles={
    {"Tank","Start on the inner rim. Pick a clear spot across the ring for the outgoing tank."},
    {"Healer","Cover the group and the route back to the bridge. Wait for marked players to get clear before dispelling."},
    {"Melee","Stay on the outer side of Anara. Keep the route behind the group open."},
    {"Ranged","Stay with the group on the outer ring. Follow the leader in small steps."}
  },
  phases={
    {name="Lunar",range="Arcane / Lunar Mark",rows={
      {"Six marks","Marked players move behind the group toward the bridge. Keep healing them until they are clear. Each dispel leaves a dangerous Collapsing Star."},
      {"Lunar Fire","The spare tank taunts. The affected tank crosses to the far side of the ring before the dispel, which hits everyone nearby."},
      {"Save space","Keep the stars behind the group and the clockwise route open. Check that the next drop is still in healing range."}}},
    {name="Starfall",range="Arcane / Starfall",rows={
      {"Move on cast completion","Wait for the cast to finish. Follow the leader clockwise in short steps to dodge the falling stars. Each impact hits within three yards."},
      {"Keep the group together","Do not race ahead. Leave the path back toward the bridge open for Lunar Mark."},
      {"Lunar Cascade at 50%","Anara moves to the center. Heal through three waves of Arcane damage and knockbacks. Check what is behind you before the first wave."}}},
    {name="Umbral",range="Shadow / Umbral Mark",rows={
      {"Six marks","Starfall stops. Take Umbral Mark outside the group, close to old stars without stepping into them. Wait for a clear drop before dispelling."},
      {"Clear old stars","The new mass pulls in nearby players and consumes nearby stars from phase one. Keep unmarked players away."},
      {"Umbral Fire","Swap tanks as before. Dispel the outgoing tank only when clear of allies on the opposite side."}}},
    {name="Singularity",range="Shadow / Singularity",rows={
      {"Watch the center","If Anara returns to the center and channels Singularity, move to clear ground at the outer edge immediately."},
      {"Resist the pull","Keep running away from the center for the 15-second channel. Touching the shadow mass is lethal."},
      {"Keep healing","Cover the raid through ticking Shadow damage. Stay in range of a healer and avoid leftover stars as you move."}}}
  },
  mapLegend={
    {boss,{"LunarRing","Lunar Mark"}},
    {boss,lunar,{"StarStep","Move clockwise"}},
    {boss,lunar,{"Enfeeble","Umbral Mark"}},
    {boss,{"GravityWell","Lethal center"}},
    {boss}
  },
  mapText={
    {"Lunar Mark",nil,"Six players move toward the bridge. Dispel only when clear of the group."},
    {"Starfall",nil,"Step clockwise together after the cast. Leave old stars behind."},
    {"Umbral Mark",nil,"Drop near old stars to clear them. Keep allies away from the pull."},
    {"Singularity",nil,"Run outward for 15 seconds. Stay clear of the lethal center."},
    {"Opening positions",nil,"Start right of the bridge."}
  }
}
function guide.drawings(art,caption,pin,layers)
  local marked={[4]=1,[7]=2,[9]=3,[13]=4,[16]=5,[19]=6}
  for i,f in ipairs(layers) do
    art(f,"MoonTerrace",188,188,376,"BACKGROUND")
    caption(f,138,20,100,"BRIDGE",12)
    if i==4 then
      art(f,"GravityWell",188,188,106,"BORDER")
      art(f,"Peak11",188,188,38)
    else
      local y=i==2 and 211 or 164
      art(f,"Peak11",266,y,33)
      pin(f,1,254,y-32,18)
      pin(f,1,254,y+32,18)
      if i==2 or i==3 then
        for j=0,5 do art(f,"MoonBurst",117+j%3*26,67+math.floor(j/3)*26,22) end
      end
      if i==2 then art(f,"StarStep",289,295,58) end
    end
    for j=1,20 do
      local role=j<=2 and 1 or j<=8 and 3 or j<=12 and 2 or 4
      if i==4 then
        local angle=math.rad(j*18)
        pin(f,role,188+138*math.cos(angle),188+138*math.sin(angle),20)
      elseif j>2 then
        local n=marked[j]
        if (i==1 or i==3) and n then
          local x=201+(n-1)%3*33
          local y=58+math.floor((n-1)/3)*33
          art(f,i==1 and "LunarRing" or "Enfeeble",x,y,32,"BORDER")
          pin(f,role,x,y,18)
        else
          local k=j-3
          pin(f,role,294+math.floor(k/6)*23,(i==2 and 146 or 115)+(k%6)*21,18)
        end
      end
    end
  end
end
addon.anara=guide
