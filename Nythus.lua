local _,addon=...
local boss={"Peak13","Nythus"}
local bait={"BaitRing","Ranged bait"}
local guide={
  title="Nythus the Dreambound",short="Nythus",npc=250078,icon="Peak13",
  raid="HYJAL SUMMIT   /   20 PLAYERS",hasMap=true,
  hints={
    {"Before the pull","Assign two ranged players to alternate as the farthest target. Give each a healer and agree who takes over if one gets rooted."},
    {"Positioning","Face Nythus left. Group on his right flank and leave two clear lanes down the middle for the assigned pair."}
  },
  roles={
    {"Tank","Only the active tank stands on the left. Swap after one or two breaths and keep the boss facing away."},
    {"Healer","Cover both ranged players from the group. Plan for constant raid damage and extra healing on rooted players."},
    {"Melee","Stay together on the right flank. Save quick area attacks to free trapped allies."},
    {"Ranged","Two assigned players alternate at the back. Everyone else stays closer to Nythus on the right."}
  },
  phases={
    {name="Setup",range="Breath of Decay",rows={
      {"One tank in front","Point Breath of Decay away from the group. Each hit increases Nature damage taken by 60%. Swap at one or two stacks."},
      {"Right flank","Keep the raid together to break roots quickly. Only the two designated ranged players should stand farther away."},
      {"Rootbound Agony","The entire raid takes Nature damage every two seconds. Keep both ranged players in healing range and watch the outgoing tank."}}},
    {name="Lightning",range="Emerald Lightning",rows={
      {"Farthest player","Emerald Lightning hits the player farthest from Nythus. Keep everyone more than 12 yards from that player to prevent jumps."},
      {"Alternate the bait","After a hit, the other ranged player steps farther back while the first moves in. Stay in separate lanes throughout the exchange."},
      {"If a bait is rooted","The free player moves farther back. Break the roots from range so the rescue team does not carry lightning into the group."}}},
    {name="Brambles",range="Crushing Brambles",rows={
      {"Five targets","Watch for the first roots around 30 seconds. Anyone can be trapped, including a tank. A player still trapped at the end of the cast dies."},
      {"Free the group","Attack your own roots first. Cleave nearby brambles and help isolated allies from range. Stun brambles to reset their cast before it finishes."},
      {"Healing","Roots inflict Nature damage every 1.5 seconds on top of Rootbound Agony. Keep healing until everyone is free."}}},
    {name="Dream",range="Unstable Dream",rows={
      {"Full mana","At full mana Nythus starts Unstable Dream. For 30 seconds the raid gains 15% haste and greatly increased mana regeneration."},
      {"Prepare for the stun","Another set of brambles can arrive just before the damage window. Clear the roots first and keep the lightning pair separated."},
      {"Dreamless Waking","Nythus is stunned and takes double damage for ten seconds. Use burst cooldowns here. He turns friendly at 10% health."}}}
  },
  mapLegend={
    {boss,{"DecayBreath","Breath of Decay"},bait},
    {boss,bait,{"DreamBolt","Lightning target"}},
    {boss,{"RootBind","Crushing Brambles"}},
    {boss,{"DreamBurst","Double damage"}}
  },
  mapText={
    {"Opening positions",nil,"Tank left, group right. Two ranged players alternate as the farthest target."},
    {"Emerald Lightning",nil,"The rear player takes this hit. Keep allies over 12 yards away, then switch depth."},
    {"Five roots",nil,"Break your own roots. Help the stack with cleave and the isolated player from range."},
    {"Dreamless Waking",nil,"Clear roots first. Use the ten-second stun to deal double damage."}
  }
}
function guide.drawings(art,caption,pin,layers)
  local team={{1,77,122},{1,207,81},
    {3,210,121},{3,212,159},{3,243,92},{3,246,132},{3,246,173},{3,279,112},
    {2,211,197},{2,247,209},{2,286,187},{2,313,151},
    {4,278,75},{4,316,99},{4,280,149},{4,319,197},{4,278,226},{4,240,246},
    {4,204,300},{4,120,314}}
  local rooted={[3]=true,[5]=true,[9]=true,[15]=true,[19]=true}
  for i,f in ipairs(layers) do
    art(f,"DreamSanctum",188,188,376,"BACKGROUND")
    if i==1 then art(f,"DecayBreath",99,122,128,"BORDER")
    elseif i==2 then art(f,"DreamBolt",145,213,151,"BORDER")
    elseif i==4 then art(f,"DreamBurst",161,122,72,"BORDER") end
    art(f,"Peak13",161,122,42)
    for n,p in ipairs(team) do
      if i<=2 and n>=19 then art(f,"BaitRing",p[2],p[3],42,"BORDER") end
      if i==3 and rooted[n] then art(f,"RootBind",p[2],p[3],43,"BORDER") end
      pin(f,p[1],p[2],p[3],21)
    end
  end
end
addon.nythus=guide
