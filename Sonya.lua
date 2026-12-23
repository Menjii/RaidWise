local _,addon=...
local guide={
  title="Sonya Darkhallow",npc=259912,raid="BARROW DEEPS   /   10 PLAYERS",
  hasMap=true,mapKey="sonya",hintKey="Leave an exit",
  hints={
    {"Before the pull","Agree on a direction to move and a backup route. Assign healing cooldowns for sustained damage."},
    {"Positioning","Leave gaps between players. Keep one side of the room open for the group to move into."}
  },
  roles={
    {"Tank","Tank near a wall with your back to it. Leave room for the knockback and swap after Shadow Strike."},
    {"Healer","Cover opposite sides of the group. Check that the next position is in range."},
    {"Melee","Leave a clear exit beside the boss. Avoid cutting across another player's route."},
    {"Ranged","Spread out with a free lane beside you. Check healing range before moving."}
  },
  phases={
    {name="Setup",range="Setup",rows={
      {"Forceful Kick / Shadow Strike","Keep a short gap to the wall for Forceful Kick. After Shadow Strike the other tank taunts immediately. Heal the first tank through the debuff."},
      {"Mark of the Raven","At 75%, 50% and 25%, group up at the outer marker. After each break return to your spots. Kite Mark of the Raven away from allies. A second beam joins after 50%."},
      {"Avatar of Vengeance","After the last break, tank Sonya and the Avatar separately. Trade targets after Shadow Strike. Kill the Avatar first to remove the spirits."}}},
    {name="Knives",range="Fan of Knives",rows={
      {"Fan of Knives","Sonya throws knives around her for 4 seconds. Expect repeated Physical damage."},
      {"Follow-up damage","Watch for additional Physical damage every 3 seconds. Keep healing after the initial flurry."}}},
    {name="Ambush",range="Enveloping Shadows",rows={
      {"Enveloping Shadows","Sonya hides and deals Shadow damage every second. Keep healing even when you cannot see her."},
      {"Repeated ambushes","Sonya throws knives at a player's location. Move off the targeted spot and leave room for the next player to escape."}}},
    {name="Barrage",range="Shadow Barrage",rows={
      {"Shadow Barrage","Stack at the edge to bait Shadow Barrage. As Sonya blinks, move together counterclockwise, regroup and repeat for three barrages."},
      {"Preserve space","Leave pools behind. Avoid the glowing Trap of Night runes and return to your starting spots once Sonya reappears."}}}
  }
}
guide.mapLegend={
  {{"Warden","Sonya Darkhallow"}},
  {{"Warden","Sonya Darkhallow"},{"KnifeFan","Fan of Knives"}},
  {{"LegendAmbush","Ambush target"},{"LegendMove","Escape route"}},
  {{"ShadowPool","Shadow pool"}}
}

guide.mapText={
  {"Opening spread","Plan the next move","Keep the right side open in this example. Choose a backup route."},
  {"Fan of Knives","Blades / Physical damage","Heal through 4 seconds of knives and watch for damage every 3 seconds afterward. Blades do not show range."},
  {"Ambush","Red / Targeted spot","Step clear of the attack. The arrow shows one escape route. Heal through Shadow damage every second."},
  {"Shadow Barrage","Violet / Shadow pool","Group at the edge. Move together on each blink, avoiding pools and runes. Repeat three times."}
}
function guide.drawings(art,caption,pin,layers)
  local group={{1,149,79},{3,106,147},{3,149,168},{3,192,147},{2,69,201},{2,230,200},
    {4,99,263,215},{1,215,85},{4,247,299},{4,294,243}}
  local moved={{1,164,258},{1,202,258},{3,145,289},{3,183,289},{3,221,289},
    {2,126,259},{2,240,259},{4,164,318},{4,202,318},{4,240,318}}
  for i,f in ipairs(layers) do
    art(f,"WardenHall",188,188,376,"BACKGROUND")
    if i<3 then art(f,"Warden",149,124,42) end
    if i==2 then art(f,"KnifeFan",149,124,80,"BORDER")
    elseif i==3 then art(f,"AmbushStep",188,188,376,"BORDER")
    elseif i==4 then art(f,"ShadowPool",292,187,86,"BORDER") end
    for _,p in ipairs(i==4 and moved or group) do
      local x=i==3 and p[4] or p[2]
      pin(f,p[1],x,p[3],26)
    end
  end
end
addon.sonya=guide
