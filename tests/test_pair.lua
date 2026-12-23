return function(ui)
  local function count(name)
    local n=0
    for _,obj in ipairs(ui.objects) do
      if obj.path=="Interface/AddOns/RaidWise/Media/"..name..".tga" and obj:visible() then n=n+1 end
    end
    return n
  end
  local click=ui.click
  click("Barrow Deeps")
  click("Ravus & Darlissa")
  click("Starting Map")
  assert(count("Prison")==1 and count("Ravus")==2 and count("Darlissa")==2)
  assert(not ui.find("6 Reverers","Label") and count("LegendBond")==0)
  assert(not ui.find("Mechanics Preview"))
  click("Full Tactic")
  assert(ui.find("Text").enabled)
  assert(ui.find("Darlissa","Label"))
  click("Subjects")
  assert(ui.find("6 Reverers","Label") and ui.find("4 Devotees","Label"))
  click("Attraction")
  assert(count("LegendBond")==3 and not ui.find("6 Reverers","Label"))
  click("Hints")
  assert(ui.find("Text").enabled)
  assert(count("LegendBond")==0)
  click("Well of Sorrow")
  click("Starting Map")
  assert(count("Prison")==0 and count("Moonwell")==1)
end
