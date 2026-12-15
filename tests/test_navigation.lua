return function(ui)
  local click=ui.click
  assert(ui.model.npc==10184 and ui.find("Pre-pull hints","Label"))
  click("Healer")
  assert(not ui.find("Healer").enabled and ui.find("Tank").enabled)
  assert(ui.find(ui.addon.guide.roles[2][2],"Label"))
  click("Positioning")
  assert(ui.find("Starting positions","Label"))
  click("Show Full Tactic")
  click("2 - Air")
  click("Positioning")
  assert(ui.find("Air phase","Label"))
  click("3 - Landing")
  assert(ui.find("After landing","Label"))
  click("Barrow Deeps")
  local bosses=ui.addon.raids[2].bosses
  assert(#bosses==8)
  for i,g in ipairs(bosses) do
    if i>1 then click(g.short or g.title) end
    assert(ui.model.npc==g.npc and ui.find(g.title,"Label"))
    assert((ui.find("Positioning")~=nil)==(i<=7) and ui.find("Pre-pull hints","Label"))
    assert(#g.roles==4)
    for _,role in ipairs(g.roles) do
      if ui.find(role[1]).enabled then click(role[1]) end
      assert(ui.find(role[2],"Label"))
    end
    click(i>5 and "Mechanics Preview" or "Show Full Tactic")
    assert(ui.find(g.phases[1].rows[1][2],"Label"))
  end
  click("Back to Hints")
  assert(ui.find("Pre-pull hints","Label"))
end
