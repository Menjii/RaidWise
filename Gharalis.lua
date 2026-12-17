local _,addon=...
local boss={"AbyssFang","Gharalis"}
local water={"ShoreWave","Water access"}
local guide={
  title="Gharalis the Abyssal",short="Gharalis",npc=250075,icon="AbyssFang",
  raid="HYJAL SUMMIT   /   20 PLAYERS",hasMap=true,
  hints={
    {"Before the pull","Identify several routes into the water. Assign a backup tank and save burst damage for the target switch."},
    {"Positioning","Tank near the shore. Spread on dry ground and leave space between the group and the water."}
  },
  roles={
    {"Tank","Hold Gharalis near the water. Keep your route clear and call for a taunt before leaving."},
    {"Healer","Cover the shoreline as well as both tanks. Watch for players moving out of range."},
    {"Melee","Leave gaps on both flanks. Pick an exit that avoids the tank and other players."},
    {"Ranged","Spread on dry ground. Leave the shoreline open so anyone can reach the water."}
  },
  phases={
    {name="Setup",range="Gharalis / Tank swaps",rows={
      {"Vicious Bite","Swap after every bite. The initial hit leaves a heavy bleed for 20 seconds. Keep healing the outgoing tank."},
      {"Boiling Scream","The whole raid takes damage followed by 30 seconds of pulses. This cannot be dispelled. Pace healing and watch for overlapping Miasma."},
      {"Two targets in turn","Bring Gharalis to zero to expose Kathris. Save burst damage for her. The fight ends when she reaches 40% health."}}},
    {name="Miasma",range="Reeking Miasma",rows={
      {"Three targets","Reeking Miasma slows players and hurts nearby allies. Take separate routes to the water. If the active tank is marked, swap first."},
      {"Enter the water","Step into the water briefly to remove Miasma. Check that the debuff is gone before returning to dry ground."},
      {"Healing coverage","Follow the three targets with direct heals, especially while Boiling Scream is ticking. Keep the routes back clear."}}},
    {name="Spit",range="Rotting Spit",rows={
      {"Watch the projectiles","Rotting Spit aims at three players. Move out before the slow projectiles land. Avoid the pools they leave behind."},
      {"Protect the shore","Stay far enough inland to keep the pools off the waterline. Leave several paths open for the next Miasma."},
      {"If your route closes","Use a different opening. Check for other marked players before crossing their path."}}},
    {name="Kathris",npc=250077,icon="Peak4",range="Kathris / 30 seconds",rows={
      {"Switch immediately","When Gharalis falls, pick up Kathris near his body. Use burst damage to bring her to 40% health within 30 seconds."},
      {"Unstable Possession","If she returns to the body, Gharalis revives at full health. He deals 5% more damage and takes 20% more damage."},
      {"Repeat if needed","Resume tank swaps and keep water access clear. Defeat Gharalis again for another window on Kathris."}}}
  },
  mapLegend={
    {boss,water},
    {boss,water,{"SporeMark","Reeking Miasma"}},
    {boss,water,{"ShadowPool","Rotting Spit"}},
    {{"Peak4","Kathris"}}
  },
  mapText={
    {"Opening spread",nil,"Swap after every bite. Keep the shore clear and heal both tanks through the bleed."},
    {"Three targets",nil,"Take separate paths. Step into the water to clear Miasma before returning."},
    {"Rotting Spit",nil,"Dodge before impact. Keep pools inland so the raid can still reach water."},
    {"Burst window",nil,"Switch to Kathris for 30 seconds. Bring her to 40% or Gharalis returns at full health."}
  }
}
function guide.drawings(art,caption,pin,layers)
  local team={{1,168,79},{1,209,79},
    {3,138,122},{3,151,158},{3,188,171},{3,225,158},{3,238,122},{3,257,178},
    {2,94,152},{2,143,212},{2,233,212},{2,282,152},
    {4,75,201},{4,101,250},{4,146,276},{4,188,229},
    {4,188,302},{4,230,276},{4,275,250},{4,301,201}}
  local exits={[9]={26,148},[17]={188,350},[20]={351,198}}
  local dodges={[10]={115,193},[11]={261,213},[17]={219,303}}
  for i,f in ipairs(layers) do
    art(f,"AbyssShore",188,188,376,"BACKGROUND")
    art(f,i==4 and "Peak4" or "AbyssFang",188,124,42)
    if i~=4 then
      art(f,"ShoreWave",102,47,28)
      art(f,"ShoreWave",273,47,28)
    end
    for j,p in ipairs(team) do
      local x,y=p[2],p[3]
      if i==2 and exits[j] then
        x,y=unpack(exits[j])
        art(f,"SporeMark",x,y,46,"BORDER")
      elseif i==3 and dodges[j] then
        art(f,"ShadowPool",x,j==17 and 276 or y,48,"BORDER")
        x,y=unpack(dodges[j])
      end
      pin(f,p[1],x,y,21)
    end
  end
end
addon.gharalis=guide
