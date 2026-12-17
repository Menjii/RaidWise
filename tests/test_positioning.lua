return function(ui)
  local function count(name)
    local n=0
    local path="Interface/AddOns/RaidWise/Media/"..name..".tga"
    for _,o in ipairs(ui.objects) do
      if o.path==path and o:visible() then n=n+1 end
    end
    return n
  end
  ui.click("Starting Map")
  assert(count("Den")==1 and count("Drake")==2 and count("Breath")==0)
  assert(ui.find("Melee DPS","Label") and ui.find("Ranged DPS","Label"))
  assert(count("OnyFront")==1 and count("OnyTail")==1 and count("OnyLane")==0)
  ui.click("Melee")
  assert(count("Focus")==3 and ui.find("inner flank","Label"))
  ui.click("Ranged")
  assert(count("Focus")==5 and ui.find("outer flank","Label"))
  ui.click("Full Tactic")
  ui.click("2 - Air")
  assert(ui.find("Text").enabled)
  assert(count("Focus")==0 and count("Guard")==3 and count("Breath")==1)
  assert(count("Sweep")==0 and count("Drake")==0)
  assert(count("OnyLane")==1 and count("OnyDodge")==1 and count("OnyFront")==0)
  ui.click("3 - Landing")
  assert(count("Guard")==0 and count("Sweep")==1)
  assert(count("OnyTail")==1 and count("OnyLane")==0)
  ui.click("Barrow Deeps")
  ui.click("Starting Map")
  assert(count("OnyTail")==0 and count("OnyFront")==0)
  assert(count("Den")==0)
end
