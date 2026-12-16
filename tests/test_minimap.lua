return function(ui,create)
  local button=assert(ui.minimap)
  local function click() button.scripts.OnClick(button,"LeftButton") end
  button.scripts.OnEnter(button)
  button.scripts.OnLeave(button)
  click()
  assert(not ui.root:IsShown())
  ui.combat=true
  click()
  assert(not ui.root:IsShown())
  ui.combat=false
  ui.zone,ui.kind="Barrow Deeps","raid"
  click()
  assert(ui.root:IsShown() and ui.model.npc==259867)
  ui.open()
  assert(not ui.root:IsShown())
  ui.mouseX,ui.mouseY=80,160
  button.scripts.OnDragStart(button)
  button.scripts.OnUpdate(button)
  button.scripts.OnDragStop(button)
  assert(not button.scripts.OnUpdate and not ui.root:IsShown())
  assert(math.abs(ui.savedAngle()-math.pi/2)<0.001)
  local reload=create(nil,ui.savedAngle())
  assert(reload.minimap.points.CENTER[4]==75)
  assert(create().minimap.points.CENTER[4]<0)
end
