return function(ui)
  local function checkMap()
    local count=0
    local roles={Tank=true,Healer=true,Melee=true,Ranged=true}
    for _,obj in ipairs(ui.objects) do
      if obj.path and roles[obj.path:match("/Media/(%w+)%.tga$")] and obj:visible() then
        count=count+1
      end
    end
    assert(count==24,"Expected 20 players and 4 legend icons, got "..count)
  end
  ui.zone,ui.kind="Hyjal Summit","raid"
  ui.event("PLAYER_ENTERING_WORLD")
  local bosses=ui.addon.raids[3].bosses
  assert(#bosses==13 and ui.model:visible() and ui.model.npc==249790)
  local function visibleArt(name,mapOnly)
    local count=0
    for _,obj in ipairs(ui.objects) do
      if obj.path=="Interface/AddOns/RaidWise/Media/"..name..".tga" and obj:visible() then
        if not mapOnly or obj.points.TOPLEFT[1]<376 then count=count+1 end
      end
    end
    return count
  end
  local function mapArt(name) return visibleArt(name,true) end
  assert(not bosses[1].preview and #bosses[1].phases==4)
  ui.click("Starting Map")
  checkMap()
  ui.click("Full Tactic")
  for i,art in ipairs({{"WildSlash",1},{"Sapling",7},{"RootBind",2},{"PowerPulse",3}}) do
    if i>1 then ui.click(bosses[1].phases[i].name) end
    assert(mapArt("GuardianGrove")==1 and mapArt(art[1])==art[2])
    checkMap()
  end
  ui.click("Time-Lost Battalion")
  assert(ui.model:visible() and ui.model.npc==250081)
  local icon
  for _,obj in ipairs(ui.objects) do
    if obj.path=="Interface/AddOns/RaidWise/Media/Peak2.tga" then icon=obj end
  end
  assert(icon and icon.layer=="OVERLAY" and icon.points.TOPLEFT[1]==icon.parent,
    "The icon must sit above the backing and anchor directly to the journal")
  assert(not bosses[2].preview and #bosses[2].phases==4)
  ui.click("Starting Map")
  assert(mapArt("StoneFist")==0 and mapArt("TacticArrow")==1)
  checkMap()
  ui.click("Full Tactic")
  local models={250081,250081,250080,261790}
  local headers={"Peak2","FelMask","StoneFist","AstralStar"}
  for i,art in ipairs({{"FelMask",1},{"PowerPulse",4},{"BoulderLane",1},{"PowerPulse",1}}) do
    if i>1 then ui.click(bosses[2].phases[i].name) end
    assert(ui.model:visible() and ui.model.npc==models[i])
    assert(not icon:visible() and icon.path=="Interface/AddOns/RaidWise/Media/"..headers[i]..".tga")
    assert(mapArt("StoneFist")==((i==1 or i==3) and 1 or 0))
    assert(mapArt("TrailFlame")== (i==2 and 5 or 0))
    assert(mapArt("TacticArrow")== ({1,0,2,0})[i])
    assert(mapArt("TimeCourt")==1 and mapArt(art[1])==art[2])
    checkMap()
  end
  ui.click("Hints")
  assert(not icon:visible() and ui.model.npc==250081)
  ui.click("Bandalar")
  assert(not icon:visible() and ui.model:visible())
  local load=ui.model.SetCreature
  ui.model.SetCreature=function() return false end
  ui.click("Time-Lost Battalion")
  assert(icon:visible() and not ui.model:visible())
  ui.model.SetCreature=function() end
  ui.click("Full Tactic")
  ui.click("Basaltus")
  assert(icon:visible() and icon.path:match("/StoneFist%.tga$"))
  ui.model.scripts.OnModelLoaded(ui.model)
  assert(not icon:visible())
  ui.model.SetCreature=load
  ui.click("Old Gloomlurker")
  assert(ui.model:visible() and ui.model.npc==250070 and not icon:visible())
  assert(not bosses[3].preview and #bosses[3].phases==4)
  ui.click("Starting Map")
  checkMap()
  ui.click("Full Tactic")
  for i,phase in ipairs(bosses[3].phases) do
    if i>1 then ui.click(phase.name) end
    assert(mapArt("MistFen")==1 and mapArt("MistPost")==4)
    assert(mapArt("MistVeil")==1 and mapArt("GroundPing")== (i==4 and 1 or 0))
    assert(mapArt("MistPush")== (i==2 and 1 or 0))
    assert(mapArt("MistHorror")== (i==4 and 1 or 0))
    checkMap()
  end
  ui.click("Kathris")
  assert(ui.model:visible() and ui.model.npc==250077 and not icon:visible())
  assert(not bosses[4].preview and #bosses[4].phases==4)
  ui.click("Starting Map")
  checkMap()
  ui.click("Full Tactic")
  for i,count in ipairs({0,5,8,10}) do
    if i>1 then ui.click(bosses[4].phases[i].name) end
    assert(mapArt("HauntedCourt")==1 and mapArt("SoulRip")==count)
    assert(mapArt("SoulPath")== (i==1 and 0 or 1))
    checkMap()
  end
  ui.click("Elder Minderel")
  assert(ui.model:visible() and ui.model.npc==253861 and not icon:visible())
  assert(not bosses[5].preview and #bosses[5].phases==4)
  ui.click("Starting Map")
  checkMap()
  ui.click("Full Tactic")
  for i,phase in ipairs(bosses[5].phases) do
    if i>1 then ui.click(phase.name) end
    assert(mapArt("TwinGrove")==1 and mapArt("Alaro")== (i<=2 and 1 or 0))
    assert(mapArt("HuntressMoon")== (i<=2 and 2 or 0))
    assert(mapArt("GaleRoute")== (i==3 and 1 or 0))
    for _,effect in ipairs({"Bloom","Wither","Enfeeble"}) do
      assert(mapArt(effect)== (i==4 and 4 or 0))
    end
    checkMap()
  end
  ui.click("Council of Thorns")
  assert(ui.model.npc==250085 and not bosses[6].preview and #bosses[6].phases==4)
  ui.click("Starting Map")
  checkMap()
  ui.click("Full Tactic")
  for i,npc in ipairs({250085,263143,250083,250082}) do
    if i>1 then ui.click(bosses[6].phases[i].name) end
    assert(ui.model.npc==npc and ui.model:visible())
    assert(mapArt("ThornCourt")==1 and mapArt("ThornPillar")==1)
    assert(visibleArt("Tank")==5 and visibleArt("Healer")==5)
    assert(mapArt("ShadowPool")== (i==3 and 1 or 0))
    assert(mapArt("Sapling")== (i==4 and 3 or 0))
    checkMap()
  end
  ui.click("Hints")
  assert(ui.model.npc==250085)
  ui.click("The Wild King")
  assert(ui.model.npc==250079 and not bosses[7].preview and #bosses[7].phases==4)
  ui.click("Starting Map")
  assert(ui.find("Opening positions","Label") and mapArt("SilkenWeb")==0)
  checkMap()
  ui.click("Full Tactic")
  for i,phase in ipairs(bosses[7].phases) do
    if i>1 then ui.click(phase.name) end
    assert(mapArt("Rootspire")==1)
    assert(mapArt("SilkenWeb")== (i==1 and 5 or 0))
    assert(mapArt("TankGap")== ((i==2 or i==4) and 1 or 0))
    assert(mapArt("WildSpirit")== ((i==3 or i==4) and 1 or 0))
    assert(mapArt("ShadowPool")== (i==4 and 2 or 0))
    checkMap()
  end
  ui.click("Hints")
  assert(ui.find("Opening positions","Label") and mapArt("ShadowPool")==0)
  ui.click("Ancient of Decay")
  assert(ui.model.npc==250076 and not bosses[8].preview and #bosses[8].phases==4)
  ui.click("Starting Map")
  checkMap()
  ui.click("Full Tactic")
  for i,patches in ipairs({0,0,2,4}) do
    if i>1 then ui.click(bosses[8].phases[i].name) end
    assert(mapArt("RotHollow")==1 and mapArt("WildSlash")==1)
    assert(mapArt("SporePatch")==patches)
    assert(mapArt("SporeMark")== (i==2 and 2 or 0))
    assert(mapArt("BurstCap")== (i==3 and 2 or 0))
    assert(mapArt("DecayStep")== (i==3 and 2 or 0))
    checkMap()
  end
  ui.click(">")
  assert(ui.find("Sylvestris Dusksong","Label") and not bosses[9].preview)
  ui.click("Starting Map")
  assert(visibleArt("ArrowRain")==0 and visibleArt("StormFang")==0)
  checkMap()
  ui.click("Full Tactic")
  for i,npc in ipairs({257638,250071,257638}) do
    if i>1 then ui.click(bosses[9].phases[i].name) end
    assert(ui.model.npc==npc and ui.model:visible())
    -- Each visible symbol also appears once in the legend.
    assert(visibleArt("DuskTerrace")==1 and visibleArt("ThornPillar")==2)
    assert(ui.find("Pillar","Label"))
    assert((ui.find("Ruination (curse)","Label")~=nil)==(i==2))
    assert(visibleArt("ArrowRain")== (i==2 and 0 or 2))
    assert(visibleArt("StormFang")== (i==1 and 0 or 2))
    assert(visibleArt("Enfeeble")== (i==2 and 9 or 0))
    checkMap()
  end
  ui.click("Hints")
  assert(visibleArt("ArrowRain")==0 and visibleArt("StormFang")==0)
  assert(visibleArt("Peak9")==2 and visibleArt("ThornPillar")==2)
  ui.click("Gharalis")
  assert(not bosses[10].preview and #bosses[10].phases==4)
  ui.click("Starting Map")
  assert(visibleArt("ThornPillar")==0 and visibleArt("ShoreWave")==3)
  checkMap()
  ui.click("Full Tactic")
  for i,phase in ipairs(bosses[10].phases) do
    if i>1 then ui.click(phase.name) end
    assert(ui.model.npc==(i==4 and 250077 or 250075) and ui.model:visible())
    assert(visibleArt("AbyssShore")==1 and visibleArt("ShoreWave")== (i==4 and 0 or 3))
    assert(visibleArt("SporeMark")== (i==2 and 4 or 0))
    assert(visibleArt("ShadowPool")== (i==3 and 4 or 0))
    assert(visibleArt("Peak4")== (i==4 and 2 or 0))
    checkMap()
  end
  ui.click("Hints")
  assert(ui.model.npc==250075 and visibleArt("Peak4")==0)
  ui.click("Anara Chillwind")
  assert(ui.model.npc==249787 and not bosses[11].preview and #bosses[11].phases==4)
  ui.click("Starting Map")
  assert(visibleArt("LunarRing")==0 and visibleArt("ShoreWave")==0)
  checkMap()
  ui.click("Full Tactic")
  for i,phase in ipairs(bosses[11].phases) do
    if i>1 then ui.click(phase.name) end
    assert(visibleArt("MoonTerrace")==1 and ui.find("BRIDGE","Label"))
    assert(visibleArt("LunarRing")== (i==1 and 7 or 0))
    assert(visibleArt("MoonBurst")== ((i==2 or i==3) and 7 or 0))
    assert(visibleArt("StarStep")== (i==2 and 2 or 0))
    assert(visibleArt("Enfeeble")== (i==3 and 7 or 0))
    assert(visibleArt("GravityWell")== (i==4 and 2 or 0))
    checkMap()
  end
  ui.click("Hints")
  assert(visibleArt("GravityWell")==0 and ui.find("Opening positions","Label"))
  ui.click("Stillwind")
  assert(ui.model.npc==250074 and not bosses[12].preview and #bosses[12].phases==4)
  ui.click("Starting Map")
  assert(visibleArt("ShotFan")==0 and visibleArt("MoonTerrace")==0)
  checkMap()
  ui.click("Full Tactic")
  for i,phase in ipairs(bosses[12].phases) do
    if i>1 then ui.click(phase.name) end
    assert(visibleArt("HighCrag")==1)
    assert(visibleArt("ShotFan")== (i==1 and 2 or 0))
    assert(visibleArt("FreezeTrap")== (i==2 and 3 or 0))
    assert(visibleArt("GaleBird")== (i>=3 and 2 or 0))
    assert(visibleArt("RunWest")== (i==3 and 2 or 0))
    assert(visibleArt("RunSouth")== (i==4 and 2 or 0))
    checkMap()
  end
  ui.click("Hints")
  assert(visibleArt("GaleBird")==0 and ui.find("Opening circle","Label"))
  for i=1,13 do
    local g=assert(bosses[i])
    assert(not g.preview and g.npc and #g.roles==4 and #g.phases>0, g.title)
  end
  ui.click("Nythus")
  assert(ui.model.npc==250078 and ui.model:visible())
  ui.click("Starting Map")
  checkMap()
  ui.click("Full Tactic")
  for i,phase in ipairs(bosses[13].phases) do
    if i>1 then ui.click(phase.name) end
    assert(visibleArt("DreamSanctum")==1 and visibleArt("HighCrag")==0)
    assert(visibleArt("DecayBreath")== (i==1 and 2 or 0))
    assert(visibleArt("BaitRing")== (i<=2 and 3 or 0))
    assert(visibleArt("DreamBolt")== (i==2 and 2 or 0))
    assert(visibleArt("RootBind")== (i==3 and 6 or 0))
    assert(visibleArt("DreamBurst")== (i==4 and 2 or 0))
    checkMap()
  end
  ui.click("Hints")
  assert(visibleArt("DreamBurst")==0 and visibleArt("BaitRing")==3)
  assert(not ui.find(">"))
  ui.click("Personal Notes")
  ui.typeNote("Bait lightning")
  ui.click("<")
  assert(not ui.find("<") and ui.find("Bandalar","Label"))
  ui.click(">")
  ui.click("Nythus")
  ui.click("Personal Notes")
  assert(ui.editor.text=="Bait lightning")
  ui.click("Barrow Deeps")
  assert(ui.model:visible() and ui.model.npc==259867 and ui.find(">") and not ui.find("<"))
end
