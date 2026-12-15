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
  click("Amethrax")
  click("Starting Map")
  assert(count("Geode")==1 and count("Frosthall")==0 and count("Focus")==3)
  assert(not ui.find("Geode Pulse","Label") and count("Unstable")==0)
  click("Ranged")
  assert(count("Focus")==4)
  click("Full Tactic")
  assert(ui.find("Text").enabled)
  assert(count("Focus")==0 and ui.find("Two Geode Pulses","Label"))
  click("2 - Move")
  assert(count("Unstable")==1 and count("FirstMove")==1)
  click("3 - Swap")
  assert(count("Taunt")==1 and count("FirstMove")==0)
  click("4 - Reset")
  assert(count("Unstable")==2 and count("NextMove")==1 and count("Taunt")==0)
  click("Chillhowl")
  click("Starting Map")
  assert(count("Geode")==0 and count("Frosthall")==1)
end
