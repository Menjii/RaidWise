local _,addon=...
local guide={
  title="Sonya Darkhallow",npc=259912,raid="BARROW DEEPS   /   10 PLAYERS",
  preview=true,hasMap=true,mapKey="sonya",hintKey="Leave an exit",
  hints={
    {"Before the pull","Agree on a direction to move and a backup route. Assign healing cooldowns for sustained damage."},
    {"Positioning","Leave gaps between players. Keep one side of the room open for the group to move into."}
  },
  roles={
    {"Tank","Start with open ground on one side. Call the next position before moving."},
    {"Healer","Cover opposite sides of the group. Check that the next position is in range."},
    {"Melee","Leave a clear exit beside the boss. Avoid cutting across another player's route."},
    {"Ranged","Spread out with a free lane beside you. Check healing range before moving."}
  },
  phases={
    {name="Setup",range="Setup",rows={
      {"Example layout","Start slightly off center. The right side is open in this example. Pick your next position before the pull."},
      {"Combat log notes","Deepening Shadows led the damage breakdown in the first public kill. Watch for Shadow Strike, Shadow Sphere and Mark of the Raven too."},
      {"Reading the maps","These tabs illustrate individual abilities. Their order and timing are unconfirmed."}}},
    {name="Knives",range="Fan of Knives",rows={
      {"Fan of Knives","Sonya throws knives around her for 4 seconds. Expect repeated Physical damage."},
      {"Follow-up damage","Watch for additional Physical damage every 3 seconds. Keep healing after the initial flurry."}}},
    {name="Ambush",range="Enveloping Shadows",rows={
      {"Enveloping Shadows","Sonya hides and deals Shadow damage every second. Keep healing even when you cannot see her."},
      {"Repeated ambushes","Sonya throws knives at a player's location. Move off the targeted spot and leave room for the next player to escape."}}},
    {name="Barrage",range="Shadow Barrage",rows={
      {"Shadow Barrage","Shadow knives hit nearby players and leave a pool behind. Move to adjacent clear ground."},
      {"Preserve space","Keep the pool behind the group. Check that everyone has a clear path before moving again. No fixed pool duration is assumed."}}}
  }
}
guide.mapLegend={
  {{"Warden","Sonya Darkhallow"}},
  {{"Warden","Sonya Darkhallow"},{"KnifeFan","Fan of Knives"}},
  {{"LegendAmbush","Ambush target"},{"LegendMove","Escape route"}},
  {{"Warden","Sonya Darkhallow"},{"ShadowPool","Shadow pool"}}
}

guide.mapText={
  {"Opening spread","Plan the next move","Keep the right side open in this example. Choose a backup route."},
  {"Fan of Knives","Blades / Physical damage","Heal through 4 seconds of knives and watch for damage every 3 seconds afterward. Blades do not show range."},
  {"Ambush","Red / Targeted spot","Step clear of the attack. The arrow shows one escape route. Heal through Shadow damage every second."},
  {"Shadow Barrage","Violet / Shadow pool","Move onto clear ground beside the pool. Leave space for the next move."}
}
function guide.drawings(art,caption,pin,layers)
  local group={{1,149,79},{3,106,147},{3,149,168},{3,192,147},{2,69,201},{2,230,200},
    {4,99,263,215},{4,151,304},{4,247,299},{4,294,243}}
  local moved={{1,249,88},{3,210,164},{3,249,182},{3,289,164},{2,163,215},{2,303,213},
    {4,101,265},{4,158,304},{4,232,296},{4,279,259}}
  for i,f in ipairs(layers) do
    art(f,"WardenHall",188,188,376,"BACKGROUND")
    if i~=3 then art(f,"Warden",i==4 and 249 or 149,i==4 and 135 or 124,42) end
    if i==2 then art(f,"KnifeFan",149,124,80,"BORDER")
    elseif i==3 then art(f,"AmbushStep",188,188,376,"BORDER")
    elseif i==4 then art(f,"ShadowPool",149,124,109,"BORDER") end
    for _,p in ipairs(i==4 and moved or group) do
      local x=i==3 and p[4] or p[2]
      pin(f,p[1],x,p[3],26)
    end
  end
end
addon.sonya=guide
