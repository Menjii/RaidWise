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
  click("Del'lynar Songwood")
  click("Starting Map")
  assert(count("Songwood")==2 and count("PowerPulse")==0 and count("OrbRoute")==0)
  click("Mechanics Preview")
  click("Tempest")
  assert(ui.find("Text").enabled)
  assert(count("PowerPulse")==2)
  click("Orb")
  assert(count("OrbRoute")==1 and count("PowerPulse")==0)
  click("Advance")
  assert(count("EchoMage")==3 and count("ManaPool")==4 and count("OrbRoute")==0)
  click("Hints")
  assert(ui.find("Text").enabled)
  assert(count("EchoMage")==0 and count("ManaPool")==0 and count("PowerPulse")==0)
end
