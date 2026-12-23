local _,addon=...
local guide={
  title="Ravus and Darlissa",short="Ravus & Darlissa",npc=259905,
  raid="BARROW DEEPS   /   10 PLAYERS",
  hasMap=true,mapKey="pair",hintKey="Example split",
  hints={
    {"Before the pull","Pick a caller and agree on names for both sides. The map shows one possible layout."},
    {"Positioning","Try two groups of five. Leave the middle open and check healing range before the pull."}
  },
  roles={
    {"Tank","Agree on one boss each for this setup. Keep the opposite side in view."},
    {"Healer","Cover one side each. Stand close enough to help across the middle."},
    {"Melee","Pick a side before the pull. Leave a clear path between the two groups."},
    {"Ranged","Use the outer lanes and check that your healer can reach you."}
  },
  phases={
    {name="Shared HP",range="Eternal Bondage",rows={
      {"Eternal Bondage","Ravus and Darlissa share health. You do not need to balance two separate health bars."},
      {"Passion Nova / Ravish","Keep the bosses far apart. Avoid standing within 30 yards of both. Top up before Passion Nova and use tank cooldowns for Ravish."},
      {"Out With a Bang","Take Out With a Bang to the edge. Leave Wicked Discharge there, then return to your side."}}},
    {name="Subjects",range="Subjects",rows={
      {"Count followers","Track Ravus Reverer and Darlissa Devotee separately. Count the effects on players, not where they stand."},
      {"Enrage at seven","Either boss enrages at seven followers. Call six as an early warning."},
      {"Example","With six Reverers and four Devotees, one more Reverer would trigger Ravus's enrage. The map shows sample counts only."}}},
    {name="Attraction",range="Primal Attraction",rows={
      {"Primal Attraction","Charmed players walk toward a boss. Call both names, slow or stun them and hit each down to 50% health to free them."},
      {"Love Crazed","Reaching the boss triggers Love Crazed. Stop damage as soon as the charm breaks. Cleanse lingering effects and heal both players."}}}
  }
}
guide.mapLegend={
  {{"Ravus","Ravus"},{"Darlissa","Darlissa"}},
  {{"Ravus","Reverers"},{"Darlissa","Devotees"}},
  {{"Ravus","Ravus"},{"Darlissa","Darlissa"},{"LegendBond","Charmed players"}}
}

guide.mapText={
  {"Shared health","Eternal Bondage","Both bosses share one health pool. Left and right are example assignments."},
  {"Subject counts","Enrage at 7","Either boss enrages at 7 followers. Count effects, not positions. Ravus has 6 here."},
  {"Primal Attraction","Pink / Example pair","Stop both players before they reach a boss. Slow or stun them and bring each to 50% health."}
}
function guide.drawings(art,caption,pin,layers)
  local group={{1,102,92},{3,77,188},{3,127,188},{2,140,233},{4,76,284},
    {1,274,92},{3,249,188},{3,299,188},{2,236,233},{4,300,284}}
  for i,f in ipairs(layers) do
    art(f,"Prison",188,188,376,"BACKGROUND")
    art(f,"Ravus",102,140,46)
    art(f,"Darlissa",274,140,46)
    caption(f,37,48,130,"RAVUS",14)
    caption(f,209,48,130,"DARLISSA",14)
    if i==2 then
      caption(f,31,316,142,"6 Reverers",15)
      caption(f,203,316,142,"4 Devotees",15)
    elseif i==3 then
      for _,x in ipairs({76,300}) do art(f,"LegendBond",x,284,54,"BORDER") end
    end
    for _,p in ipairs(group) do pin(f,p[1],p[2],p[3],26) end
  end
end
addon.pair=guide
