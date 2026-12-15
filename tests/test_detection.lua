return function(ui)
  ui.zone,ui.kind="Barrow Deeps","party"
  ui.event("PLAYER_ENTERING_WORLD")
  assert(ui.model.npc==10184)
  ui.kind="raid"
  ui.event("ZONE_CHANGED_NEW_AREA")
  assert(ui.model.npc==259867)
  ui.click("Amethrax")
  ui.event("PLAYER_ENTERING_WORLD")
  assert(ui.model.npc==259907)
  ui.open()
  ui.zone,ui.id="Localized name",249
  ui.event("ZONE_CHANGED_NEW_AREA")
  assert(not ui.root:IsShown())
  ui.open()
  assert(ui.model.npc==10184)
  ui.zone,ui.id="The Barrow Deeps",nil
  ui.event("PLAYER_ENTERING_WORLD")
  assert(ui.model.npc==259867)
end
