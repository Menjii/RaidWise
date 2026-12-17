return function(ui)
  ui.click("Full Tactic")
  ui.combat=true
  ui.event("PLAYER_REGEN_DISABLED")
  assert(not ui.root:IsShown())
  ui.open()
  assert(ui.root:IsShown() and ui.find("Pre-pull hints","Label"))
  ui.click("Starting Map")
  ui.click("Full Tactic")
  ui.click("2 - Air")
  assert(ui.find("Dodge sideways","Label"))
  ui.open()
  assert(not ui.root:IsShown())
  ui.combat=false
  ui.open()
  assert(ui.find("Pre-pull hints","Label") and not ui.find("Hints").enabled)
end
