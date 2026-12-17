local _,addon=...
local boss={"Peak12","Stillwind"}
local bird={"GaleBird","Bird / Wind source"}
local guide={
  title="Tracker Stillwind",short="Stillwind",npc=250074,icon="Peak12",
  raid="HYJAL SUMMIT   /   20 PLAYERS",hasMap=true,startingMap=5,
  hints={
    {"Before the pull","Assign someone to watch the rim and call the bird's position. Agree on directions everyone can recognize."},
    {"Positioning","Tank near the center. Form a loose circle around Stillwind with clear paths to either side. Stay away from the cliff."}
  },
  roles={
    {"Tank","Hold the center. Keep the spare tank and melee clear of your frontal cleave."},
    {"Healer","Stay in range of both tanks. Split coverage for players with bleeds."},
    {"Melee","Use the flanks and rear. Plan a sideways dodge that avoids the active tank."},
    {"Ranged","Keep the rim in view. Leave enough room to move without crossing the edge."}
  },
  phases={
    {name="Fire",range="Fiery Armaments",rows={
      {"Alternating weapons","Stillwind starts with fire and switches between fire and frost every 45 seconds. Stay near the center throughout the fight."},
      {"Multi-Shot","Watch Stillwind turn toward a random player. Step sideways out of the cone for the four-second volley. Avoid the tank's side because Burning Blade cleaves."},
      {"Serrated Barb","Spot heal bleeding players for 15 seconds in both phases. Keep them clear of the volley. Biting Chill slows the raid and adds steady Frost damage."}}},
    {name="Traps",range="Frosted Armaments",rows={
      {"Freezing Arrow","Two players get traps at their feet. Move off immediately. Triggering a trap deals damage and stuns you, then leaves slowing ice."},
      {"Optional ice patches","An assigned spare tank can trigger a trap early to prepare ice for the wind. The patch can help resist the push. Avoid triggering a fresh trap mid-gust."},
      {"Pierce Armor","Swap when the armor reduction lands. Check the debuff because the attack can miss. Chilling Blade also slows the tank."}}},
    {name="Wind",range="Howling Wind",rows={
      {"Look for the bird","After Freezing Arrow, check the edge for Stillwind's bird. It marks the source of the push. The left side is an example."},
      {"Run toward the source","Move against the initial push for about five seconds. Stay on the platform. Being blown over the edge is lethal."},
      {"Prepare to turn","Keep watching the rim. The push can change direction and becomes stronger at the end."}}},
    {name="Shift",range="Howling Wind / Final gust",rows={
      {"Follow the new call","Turn toward the new source immediately. The lower edge is an example. Run against the stronger push for the final two seconds."},
      {"Protect your footing","Use prepared ice if available. Do not chase the bird to the rim. Keep enough room behind you to survive the gust."},
      {"Regroup","Return to the center when the wind stops. Watch for more traps until the weapons switch back to fire."}}}
  },
  mapLegend={
    {boss,{"ShotFan","Multi-Shot"}},
    {boss,{"FreezeTrap","Freezing Trap"}},
    {boss,bird,{"RunWest","Run / Example"}},
    {boss,bird,{"RunSouth","Run / Example"}},
    {boss}
  },
  mapText={
    {"Dodge the volley",nil,"Leave the cone sideways. Stay clear of Burning Blade near the active tank."},
    {"Freezing Arrow",nil,"Step off both traps. Only trigger one deliberately if assigned to prepare ice."},
    {"First gust",nil,"Run toward the bird to counter the push. Watch for a change of direction."},
    {"Stronger gust",nil,"Turn toward the new source. Stay away from the rim and return to center after the gust."},
    {"Opening circle",nil,"Keep Stillwind near the middle."}
  }
}
function guide.drawings(art,caption,pin,layers)
  for i,f in ipairs(layers) do
    art(f,"HighCrag",188,188,376,"BACKGROUND")
    art(f,"Peak12",188,188,40)
    if i==1 then
      art(f,"ShotFan",266,188,150,"BORDER")
    elseif i==2 then
      art(f,"FreezeTrap",98,155,34)
      art(f,"FreezeTrap",284,207,34)
    elseif i==3 then
      art(f,"GaleBird",31,188,37)
      art(f,"RunWest",80,188,50)
    elseif i==4 then
      art(f,"GaleBird",188,345,37)
      art(f,"RunSouth",188,307,45)
    end
    pin(f,1,188,134,21)
    -- Leave a gap in both rings for the volley or the movement arrow.
    local gap=({0,0,180,90,0})[i]
    local function place(role,radius,degrees)
      local angle=math.rad(degrees)
      pin(f,role,188+radius*math.cos(angle),188+radius*math.sin(angle),21)
    end
    local melee=i==4 and {0,33,66,114,147,180,213} or
      i==3 and {-30,0,30,60,90,120,150} or {42,73,104,135,166,197,228}
    for j,angle in ipairs(melee) do place(j==4 and 1 or 3,60,angle) end
    for j=0,11 do
      place(j%3==0 and 2 or 4,118,gap+40+j*280/11)
    end
  end
end
addon.stillwind=guide
