local _,addon=...
local guide={
  title="Khalith the Dreadspinner",short="Khalith",npc=259902,
  raid="BARROW DEEPS   /   10 PLAYERS",mapKey="khalith",hasMap=true,
  hintKey="Leave a clear lane",
  hints={
    {"Before the pull","Assign a primary and backup slow. Agree on poison dispels and have one player call target switches."},
    {"Positioning","Keep the middle accessible and leave room to run around it. Track both enemies, even when attacking only one."}
  },
  roles={
    {"Tank","Hold Arrax near the middle. Save mitigation for heavy hits and avoid dragging him through the group."},
    {"Healer","Cover opposite sides of the room. Keep the tank in range and coordinate poison removal."},
    {"Melee","Stay close to Arrax. Leave space behind you and be ready to move if Khalith turns."},
    {"Ranged","Stand outside the movement lane. Keep both enemies in range and be ready to take over slows."}
  },
  phases={
    {name="1 - Setup",range="Arrax",rows={
      {"Anchor Arrax","One tank holds Broodweaver Arrax near the middle. Khalith follows a chosen player. Keep her slowed and leave room for that player to circle."},
      {"Dreadful Pierce","Use mitigation before the strike. Heal the tank promptly because Ruinous Blight can follow immediately."},
      {"Ruinous Blight","Cover the initial raid hit, then dispel the poison. Give low-health players priority and split dispels to avoid wasting casts."}}},
    {name="2 - Fixate",range="Khalith",rows={
      {"Run the loop","If Khalith picks you, run around Arrax for the duration of Fixate, about 20 seconds. The clockwise route is an example. Stay ahead of her, widening the loop if necessary."},
      {"Cover the runner","Keep slows active on Khalith. If the assigned player is running, the backup takes over. Keep the bosses close enough for cleave only when safe."},
      {"Watch the handoff","Khalith can select a new target almost immediately. Melee should prepare to move before Fixate ends. Call the next runner and keep the lane clear."}}},
    {name="3 - Rescue",range="If caught",rows={
      {"Coiled Gallows","If Khalith catches her target, a cocoon traps the player. Switch to the cocoon immediately and break it. Keep slowing Khalith during the rescue."},
      {"Recover","Heal the freed player and resume the spread. Keep Arrax stable and prepare for the next Fixate. A rescue is only needed if someone gets caught."},
      {"Finish together","The surviving boss powers up when the other dies. Compare health bars and switch damage to the healthier boss. Aim to finish both together."}}}
  }
}
guide.mapLegend={
  {{"Arrax","Arrax"},{"Khalith","Khalith"}},
  {{"Arrax","Arrax"},{"Khalith","Khalith"},{"LegendLoop","Kite route"},{"Focus","Fixate target"}},
  {{"Arrax","Arrax"},{"Khalith","Khalith"},{"SilkTrap","Trapped player"}}
}

guide.mapText={
  {"Opening positions","Green Arrax / Pink Khalith","Hold Arrax in the middle. Keep a lane open between melee and the outer group. Balance damage across both bosses."},
  {"Fixate","Gold ring / Example runner","Circle Arrax. Slow Khalith and watch for a new target."},
  {"Coiled Gallows","White silk / Trapped player","Only if caught: break the cocoon immediately. Keep Arrax in place, cover the next runner and finish both bosses together."}
}
local group={{1,188,135},{3,144,195},{3,232,195},{3,188,235},
             {2,42,177},{2,334,177},{4,92,285},{4,284,285},{4,188,326}}
function guide.drawings(art,caption,pin,layers)
  for i,f in ipairs(layers) do
    art(f,"WebbedHall",188,188,376,"BACKGROUND")
    if i==2 then art(f,"KiteLoop",188,188,376,"BORDER") end
    art(f,"Arrax",188,184,39)
    caption(f,150,204,76,"ARRAX",11)
    art(f,"Khalith",88,184,39)
    caption(f,i==2 and 15 or 49,206,78,"KHALITH",11)
    for _,p in ipairs(group) do pin(f,p[1],p[2],p[3],26) end
    if i==3 then
      art(f,"SilkTrap",105,126,50)
      caption(f,57,84,96,"COCOON",12)
    else
      local y=i==1 and 42 or 84
      pin(f,4,188,y,26)
      if i==2 then
        art(f,"Focus",188,y,40,"OVERLAY")
        caption(f,136,44,104,"FIXATE",12)
      end
    end
  end
end
addon.khalith=guide
