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
  click("Well of Sorrow")
  click("Starting Map")
  assert(count("Moonwell")==1 and count("PowerPulse")==0 and count("Focus")==2)
  click("Ranged")
  assert(count("Focus")==5)
  click("Full Tactic")
  assert(ui.find("Text").enabled)
  assert(count("Focus")==0 and ui.find("Well of Sorrow","Label"))
  click("2 - Power")
  assert(count("PowerPulse")==4 and count("CleansePool")==0)
  click("3 - Tears")
  assert(count("CorruptTear")==4 and count("PowerPulse")==0)
  click("4 - Burn")
  assert(count("CleansePool")==4 and count("PowerPulse")==4 and count("CorruptTear")==0)
  click("Hints")
  assert(ui.find("Text").enabled)
  assert(count("CleansePool")==0 and count("PowerPulse")==0)
end
