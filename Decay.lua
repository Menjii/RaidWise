local _,addon=...
local guide={
  title="Ancient of Decay",npc=250076,icon="Peak8",raid="HYJAL SUMMIT   /   20 PLAYERS",
  hasMap=true,hintKey="Drop left, move right",
  hints={
    {"Before the pull","Choose a side for dispels and reserve the opposite side for movement. Assign one leader for each stack."},
    {"Positioning","Face the boss away. Group melee behind the boss and stack ranged with healers farther back."}
  },
  roles={
    {"Tank","Keep the front clear of allies. Swap after one or two breaths. Agree on a direction to move the boss."},
    {"Healer","Stay with ranged. Check the drop area is in range and wait for each player to reach it before dispelling."},
    {"Melee","Stack behind the boss. Follow the melee leader and leave a path to the dispel side."},
    {"Ranged","Stack with healers. Keep the movement side clear and follow one leader."}
  },
  phases={
    {name="Setup",range="Rotting Breath",rows={
      {"One phase","These maps show a repeating movement plan. This example reserves the left for dispels and the right for escape."},
      {"Rotting Breath","Only the active tank stands in front. Each stack cuts healing received by 25% for 30 seconds. Swap after one or two stacks."},
      {"Putrid Strike","Keep the tank topped up. The instant hit is most dangerous while healing is reduced. Keep the cone away from both stacks during swaps."}}},
    {name="Mycosis",range="Controlled dispels",rows={
      {"Two targets","Both players leave their stacks on the assigned side. Keep them alive through ticking Nature damage while they move."},
      {"Wait for the call","Dispel each player only after they reach the drop area. A mushroom patch appears where the effect is removed. Return along clear ground."},
      {"Spore-Scarred","Avoid the patches. Each stack increases Nature damage taken by 20% and cannot be removed. Never drop a patch in the escape lane."}}},
    {name="Putrefaction",range="Exploding mushrooms",rows={
      {"Watch the channel","Expect Putrefaction roughly every 30-40 seconds. For seven seconds, explosive mushrooms appear under players."},
      {"Small steps","Follow your stack leader toward the clear side. Move just far enough to avoid each explosion. Running ahead wastes space for the next step."},
      {"Check the ground","These mushrooms vanish after exploding. Keep avoiding the patches left by Mycosis."}}},
    {name="Relocate",range="Reset the stacks",rows={
      {"When space runs out","As patches accumulate, shift the boss toward open ground. Call the move before either group runs out of room."},
      {"Keep the same facing","The active tank moves first. Melee follow behind the boss. Ranged and healers rebuild their stack with the dispel area in reach."},
      {"Preserve the route","Pick fresh drop spots on the same side. Keep clear ground on the opposite side for the next Putrefaction."}}}
  },
  mapLegend={
    {{"WildSlash","Rotting Breath"},{"Peak8","Ancient of Decay"}},
    {{"WildSlash","Rotting Breath"},{"Peak8","Ancient of Decay"},{"SporeMark","Mycosis target"}},
    {{"WildSlash","Rotting Breath"},{"SporePatch","Spore patch"},{"BurstCap","Explosion"},{"DecayStep","Move right"}},
    {{"WildSlash","Rotting Breath"},{"Peak8","Ancient of Decay"},{"SporePatch","Spore patch"}}
  },
  mapText={
    {"Opening stacks","Red / Rotting Breath","Only the active tank stands in the cone. Melee group behind the boss. Ranged and healers share a second stack."},
    {"Two targets","Green rings / Mycosis","Both marked players move left. Wait until each is clear of the group before dispelling. Keep the right side open."},
    {"Putrefaction","Orange / Explosions","Step right together. Orange clears after the blast. Avoid green patches."},
    {"New position","Green / Old patches","Shift the boss right as space runs out. Reform both stacks. Keep dropping left and moving right."}
  }
}
function guide.drawings(art,caption,pin,layers)
  for i,f in ipairs(layers) do
    art(f,"RotHollow",188,188,376,"BACKGROUND")
    local boss=i==4 and 230 or 161
    local x=i==3 and 200 or boss
    art(f,"WildSlash",boss,76,88,"BORDER")
    art(f,"Peak8",boss,115,41)
    pin(f,1,boss,68,21)
    pin(f,1,boss+45,116,21)
    if i>=3 then
      for _,y in ipairs({172,268}) do
        art(f,"SporePatch",58,y,48)
        if i==3 then
          art(f,"BurstCap",119,y,42)
          art(f,"DecayStep",294,y,58)
        else
          art(f,"SporePatch",108,y+20,48)
        end
      end
    end
    for j=0,5 do
      if i==2 and j==0 then
        art(f,"SporeMark",58,172,49,"BORDER")
        pin(f,3,58,172,21)
      else
        pin(f,3,x+(j%3-1)*32,155+math.floor(j/3)*31,21)
      end
    end
    for j=0,11 do
      if i==2 and j==4 then
        art(f,"SporeMark",58,268,49,"BORDER")
        pin(f,4,58,268,21)
      else
        pin(f,j<4 and 2 or 4,x+(j%4-1.5)*32,235+math.floor(j/4)*32,21)
      end
    end
  end
end
addon.decay=guide
