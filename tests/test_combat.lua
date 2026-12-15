return function(ui)
  ui.click("Show Full Tactic")
  ui.combat=true
  ui.event("PLAYER_REGEN_DISABLED")
  assert(not ui.root:IsShown())
  ui.open()
  assert(not ui.root:IsShown())
  ui.combat=false
  ui.open()
  assert(ui.find("Pre-pull hints","Label") and not ui.find("Back to Hints"))
end
