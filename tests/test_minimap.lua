return function(ui,create)
  local button=assert(ui.minimap)
  local textures=0
  for _,obj in ipairs(ui.objects) do
    if obj.parent==button and obj.kind=="Texture" then
      textures=textures+1
      assert(obj.path=="Interface/AddOns/RaidWise/Media/MinimapOwl.tga")
    end
  end
  assert(textures==1)
  local function click() button.scripts.OnClick(button,"LeftButton") end
  button.scripts.OnEnter(button)
  button.scripts.OnLeave(button)
  click()
  assert(not ui.root:IsShown())
  ui.combat=true
  click()
  assert(ui.root:IsShown())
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
