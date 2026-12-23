local _,addon=...
local guide={
  title="The Wild King",npc=250079,icon="Peak7",raid="HYJAL SUMMIT   /   20 PLAYERS",
  hasMap=true,startingMap=5,hintKey="Keep the front clear",
  hints={
    {"Before the pull","Prepare Nature resistance. Assign poison removal and fear protection. Save healing cooldowns for the final stretch."},
    {"Positioning","Pull Valdrus to the center facing away. The first form is random. Agree on calls to group up or spread out."}
  },
  roles={
    {"Tank","Face the boss away from the group. The spare tank starts behind him with melee."},
    {"Healer","Start about twelve yards behind the boss. Plan mana use for sustained raid damage."},
    {"Melee","Start behind Valdrus. Keep an escape route open on each side."},
    {"Ranged","Spread behind the boss and keep the center in range for quick target switches."}
  },
  phases={
    {name="Spider",range="Spider / Silken Tomb",rows={
      {"Watch the form","The first three tabs are possible forms in any order. Expect changes roughly every 30 seconds until 45% health."},
      {"Silken Tomb","Close to within ten yards of the boss. Break all five webs quickly with area damage. Keep the tanks in healing range."},
      {"Malignancy","Clear poison from five players. Use Poison Cleansing Totem where available. Keep watching for spirits below 65%."}}},
    {name="Lizard",range="Thunder Lizard",rows={
      {"Chain Lightning","Spread out before lightning jumps between players. Each jump hits harder. Melee and the spare tank stay at least ten yards from the active tank."},
      {"Savage Slam","Watch for the three-second cast. Move away from the charge target to avoid the impact and stun within 15 yards."},
      {"Dreamfall","At 85% health, Dreamfall starts in any form. Rotate healing cooldowns for raid damage every two seconds until the fight ends."}}},
    {name="Raven",range="Dread Raven / Spirits",rows={
      {"Dire Laceration","Swap tanks immediately. The bleed halves healing received for 30 seconds. Keep healing the outgoing tank."},
      {"Dreadful Screech","Use Tremor Totem or Fear Ward to protect the raid. Hold your positions unless a spirit targets you."},
      {"All forms from 65%","Wild Spirits appear about every eight seconds. Ranged switch immediately. Kite through the boss for cleave. Contact triggers a large explosion."}}},
    {name="Wild Form",range="Wild Form / 45%",rows={
      {"Final transformation","At 45%, prepare for combined mechanics. Spread out. Chain Lightning starts on the active tank. Keep that tank isolated and use Grounding Totem if available."},
      {"Keep swapping","Taunt on Dire Laceration. Protect against fear and cure Malignancy while healers sustain the raid through Dreamfall."},
      {"Assimilation","Leave pools immediately. They drain health and heal Valdrus. Check the next safe spot before moving so lightning cannot jump."}}}
  },
  mapLegend={
    {{"Peak7","Valdrus"},{"SilkenWeb","Silken Tomb"}},
    {{"Peak7","Valdrus"},{"TankGap","Tank spacing"}},
    {{"Peak7","Valdrus"},{"WildSpirit","Wild Spirit"}},
    {{"Peak7","Valdrus"},{"TankGap","Tank spacing"},{"ShadowPool","Assimilation"},{"WildSpirit","Wild Spirit"}},
    {{"Peak7","Valdrus"}}
  },
  mapText={
    {"Silken Tomb","White / Five webs","Close in around the boss. Break all five webs quickly, then clear poison and check the next form."},
    {"Thunder Lizard","Blue / Tank spacing","Spread for lightning. Stay ten yards from the active tank and move away from the charge target."},
    {"Dread Raven","Mint / Wild Spirit","Swap tanks on the bleed. Spirits can appear in any form from 65%. Kite away and focus the spirit."},
    {"Wild Form","Violet / Assimilation","Avoid pools and keep the tank isolated. Spirits still spawn. Kite your spirit while ranged kill it."},
    {"Opening positions","Gold / Valdrus","Start behind the boss and wait for the first form."}
  }
}
function guide.drawings(art,caption,pin,layers)
  local webs={[2]=true,[4]=true,[8]=true,[13]=true,[17]=true}
  for i,f in ipairs(layers) do
    art(f,"Rootspire",188,188,376,"BACKGROUND")
    local close=i==1
    local spread=i==2 or i==4
    local y=close and 173 or 139
    art(f,"Peak7",188,y,40)
    if spread then art(f,"TankGap",188,75,92,"BORDER") end
    if i==3 or i==4 then art(f,"WildSpirit",65,166,36) end
    if i==4 then
      art(f,"ShadowPool",106,108,58,"BORDER")
      art(f,"ShadowPool",297,190,50,"BORDER")
    end
    pin(f,1,188,close and 128 or spread and 75 or 96,21)
    for n=1,19 do
      local role=n==1 and 1 or n<=7 and 3 or n<=11 and 2 or 4
      local x,py
      if close then
        local inner=n<=7
        local radius=inner and 46 or 83
        local angle=math.rad(inner and (n-1)*40-30 or (n-8)*23-36)
        x,py=188+radius*math.cos(angle),y+radius*math.sin(angle)
        if webs[n] then art(f,"SilkenWeb",x,py,35,"BORDER") end
      elseif n<=7 then
        local angle=math.rad(15+(n-1)*25)
        local radius=spread and 76 or 49
        x,py=188+radius*math.cos(angle),y+radius*math.sin(angle)
      else
        local j=n-8
        x=188+(j%4-1.5)*(spread and 68 or 60)
        py=(spread and 240 or 222)+math.floor(j/4)*38
      end
      pin(f,role,x,py,20)
    end
  end
end
addon.wildking=guide
