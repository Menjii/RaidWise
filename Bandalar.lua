local _,addon=...
local guide={
  title="Bandalar, Summit Guardian",short="Bandalar",npc=249790,
  raid="HYJAL SUMMIT   /   20 PLAYERS",hasMap=true,hintKey="Leave the flanks open",
  hints={
    {"Before the pull","Assign a boss tank, one or two add tanks and a healer for each tank. Agree who covers magic dispels."},
    {"Positioning","Keep the front clear for the main tank. Leave a path out on each side for melee."}
  },
  roles={
    {"Tank","Face Bandalar away. The second tank covers the healers and gathers adds on a flank."},
    {"Healer","Spread across the lower half. Watch your tank and dispel roots immediately."},
    {"Melee","Stay behind Bandalar. Pick a clear side to run to before you need it."},
    {"Ranged","Spread about ten yards apart. Wait for the tank to secure adds before switching."}
  },
  phases={
    {name="Setup",range="Wild Slash",rows={
      {"One phase","The same mechanics repeat. The tabs show individual jobs during the fight. This example uses two tanks."},
      {"Wild Slash","Only the main tank stands in front. Expect a heavy hit about every 20 seconds. Top off the tank and use a defensive if low."},
      {"Thorns Aura","Melee attacks return damage. Watch your health before the next burst."}}},
    {name="Treants",range="Force of Nature",rows={
      {"Seven Treants","Expect the first wave about 15-20 seconds in, then roughly every minute. Keep attacking Bandalar while the adds appear."},
      {"Protect healers","Add tanks intercept Treants heading for healers. A paladin can use Blessing of Protection on a threatened healer."},
      {"Switch on the call","Group the wave beside Bandalar. Once tanks have threat, kill the Treants with cleave and area attacks."}}},
    {name="Roots",range="Entangling Roots",rows={
      {"Entangling Roots","A magic root can hold a player for nine seconds. Expect the first roots around 45 seconds into the fight."},
      {"Dispel immediately","Priests and paladins cover their assigned groups. Call for help if a player remains stuck."},
      {"Check your exit","Heaven's Wrath follows within seconds. Keep both flanks open and restore spacing as soon as you are free."}}},
    {name="Wrath",range="Heaven's Wrath",rows={
      {"Three targets","Marked players have five seconds to get more than ten yards from everyone else, including each other."},
      {"Melee move out","Take separate exits. Avoid the front and check for ranged players before stopping. Return after the damage lands."},
      {"Ranged and healers","Hold position if already clear. Top up marked players and check for stragglers before the next wave."}}}
  },
  mapLegend={
    {{"Peak1","Bandalar"},{"WildSlash","Wild Slash"}},
    {{"Peak1","Bandalar"},{"WildSlash","Wild Slash"},{"Sapling","Treant"}},
    {{"Peak1","Bandalar"},{"WildSlash","Wild Slash"},{"RootBind","Rooted player"}},
    {{"Peak1","Bandalar"},{"WildSlash","Wild Slash"},{"PowerPulse","Wrath target"},{"EscapeWest","Run left"}}
  },
  mapText={
    {"Opening spread","Red cone / Wild Slash","Main tank alone in front. Spread healers and ranged across the lower half. Keep both sides open."},
    {"Force of Nature","Green / Seven Treants","Intercept the adds and gather them on a flank. Switch from Bandalar once the tank has threat."},
    {"Entangling Roots","Gold / Example roots","Dispel immediately. Check both melee and ranged before Wrath. Keep the exits clear."},
    {"Heaven's Wrath","Red / Three targets","Marked melee runs left. All targets get over 10 yards from allies within 5 seconds."}
  }
}
function guide.drawings(art,caption,pin,layers)
  local team={
    {1,188,65},{1,260,131},
    {3,152,151},{3,188,155},{3,224,151},{3,152,184},{3,188,188},{3,224,184},
    {2,69,199},{2,132,226},{2,244,226},{2,307,199},
    {4,61,144},{4,315,144},{4,81,255},{4,166,268},{4,210,268},{4,295,255},
    {4,134,306},{4,242,306}
  }
  for i,f in ipairs(layers) do
    art(f,"GuardianGrove",188,188,376,"BACKGROUND")
    art(f,"WildSlash",188,73,92,"BORDER")
    art(f,"Peak1",188,114,42)
    if i==2 then
      for _,p in ipairs({{230,93},{250,87},{270,94},{230,114},{250,108},{270,115},{249,129}}) do
        art(f,"Sapling",p[1],p[2],19)
      end
    elseif i==4 then
      art(f,"EscapeWest",130,131,55)
    end
    for n,p in ipairs(team) do
      local role,x,y=unpack(p)
      if i==2 and n==2 then x,y=280,145 end
      if i==3 and (n==3 or n==18) then art(f,"RootBind",x,y,44,"BORDER") end
      if i==4 and (n==3 or n==18 or n==19) then
        if n==3 then x,y=89,100 end
        art(f,"PowerPulse",x,y,68,"BORDER")
      end
      pin(f,role,x,y,21)
    end
  end
end
addon.bandalar=guide
