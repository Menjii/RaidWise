local _,addon=...
local pillar={"ThornPillar","Pillar"}
local archer={"Peak9","Sylvestris"}
local beast={"StormFang","Stormwraith"}
local rain={"ArrowRain","Rain of Arrows"}
local guide={
  title="Sylvestris Dusksong",short="Sylvestris",npc=257638,icon="Peak9",
  raid="HYJAL SUMMIT   /   20 PLAYERS",hasMap=true,startingMap=4,hintKey="Use the whole room",
  hints={
    {"Before the pull","Choose a pillar for the tanks. Distribute mages and druids across the room so every group has curse removal in range."},
    {"Positioning","Keep ranged players at least 11 yards apart. Leave gaps for anyone forced to move."}
  },
  roles={
    {"Tank","Put your back to the pillar. Agree who takes the next shot and who calls the swap."},
    {"Healer","Cover different sides of the room. Keep both tanks in range when moving."},
    {"Melee","Use both flanks. Pick an escape route that avoids the ranged players behind you."},
    {"Ranged","Keep at least 11 yards between players. Check your spacing again after every dodge."}
  },
  phases={
    {name="1 - Sylvestris",range="Sylvestris / 100-80%",rows={
      {"Charged Shot","The second tank taunts during the four-second cast. The hit knocks back the original target and clears threat. Keep the pillar behind you."},
      {"Ricochet and Rain of Arrows","Spread to limit bounces. Leave the arrow zone immediately and avoid it for 20 seconds. Move into a gap between allies."},
      {"At 80%","Elune's Grace shields Sylvestris. Switch to Stormwraith and keep the same spacing."}}},
    {name="2 - Stormwraith",npc=250071,icon="StormFang",range="Stormwraith / 80-60%",rows={
      {"Rupture","Swap tanks at two or three bleed stacks. Keep healing the outgoing tank until the bleed expires."},
      {"Ruination","Eight players are cursed roughly every 20 seconds. Mages and druids must remove the curses before the damage hits ten seconds later."},
      {"Storm Leap","The leap damages and slows players within ten yards of the target. Stay spread while helping with curses."}}},
    {name="3 - Both",range="Shared health / 60-0%",rows={
      {"One tank per boss","Sylvestris returns at 60%. Keep both enemies close for cleave. Exchange targets on Charged Shot to manage Rupture too."},
      {"Lightning Aura","Stormwraith pulses damage within ten yards. Sustain melee and tanks. Keep removing Ruination from all eight targets."},
      {"Overlapping attacks","Rain of Arrows, Ricochet and Storm Leap can overlap. Step into open ground and keep your distance even while dodging."}}}
  },
  mapLegend={
    {pillar,archer,rain},
    {pillar,beast,{"Enfeeble","Ruination (curse)"}},
    {pillar,archer,beast,rain},
    {pillar,archer}
  },
  mapText={
    {"Charged Shot",nil,"Taunt during the cast with your back to the pillar. Dodge arrows and stay spread."},
    {"Ruination",nil,"Remove all eight curses within ten seconds. Stay spread for Storm Leap."},
    {"Shared health",nil,"Keep both bosses together. Dodge arrows without stacking."},
    {"Opening spread",nil,"Keep the tank near the pillar and leave open space between groups."}
  }
}
function guide.drawings(art,caption,pin,layers)
  local cursed={[2]=true,[4]=true,[7]=true,[9]=true,[12]=true,[14]=true,[16]=true,[19]=true}
  local team={{1,169,74},{1,207,74},
    {3,126,126},{3,151,162},{3,184,179},{3,218,163},{3,251,127},{3,251,180},
    {2,69,159},{2,127,221},{2,248,224},{2,307,159},
    {4,75,92},{4,301,92},{4,59,232},{4,317,232},
    {4,94,289},{4,156,312},{4,220,312},{4,282,289}}
  for i,f in ipairs(layers) do
    art(f,"DuskTerrace",188,188,376,"BACKGROUND")
    art(f,"ThornPillar",188,38,41)
    if i~=2 then art(f,"Peak9",i==3 and 168 or 188,122,38) end
    if i==2 or i==3 then art(f,"StormFang",i==3 and 208 or 188,122,38) end
    if i==1 or i==3 then art(f,"ArrowRain",127,221,68,"BORDER") end
    for j,p in ipairs(team) do
      local x,y=p[2],p[3]
      if j==10 and (i==1 or i==3) then x,y=183,249 end
      if i==2 and cursed[j] then art(f,"Enfeeble",x,y,37,"BORDER") end
      pin(f,p[1],x,y,20)
    end
  end
end
addon.dusksong=guide
