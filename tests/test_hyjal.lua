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
  assert(#bosses==13 and not ui.model:visible())
  local icon
  for _,obj in ipairs(ui.objects) do
    if obj.path=="Interface/AddOns/RaidWise/Media/Peak1.tga" and obj:visible() then icon=obj end
  end
  assert(icon and icon.layer=="ARTWORK" and (icon.level or 0)>1,"Portrait must appear above its backing")
  for i,g in ipairs(bosses) do
    if i==9 then ui.click(">") elseif i>1 then ui.click(g.short or g.title) end
    assert(ui.find(g.title,"Label") and g.preview and #g.roles==4)
    ui.click("Starting Map")
    checkMap()
    ui.click("Mechanics Preview")
    ui.click(g.phases[2].name)
    assert(ui.find(g.mapText[2][3],"Label"))
    checkMap()
  end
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
  assert(ui.model:visible() and ui.model.npc==259867 and not ui.find(">"))
end
