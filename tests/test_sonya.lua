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
  click("Sonya Darkhallow")
  click("Starting Map")
  assert(count("WardenHall")==1 and count("Warden")==2 and count("KnifeFan")==0)
  click("Mechanics Preview")
  click("Knives")
  assert(ui.find("Text").enabled)
  assert(count("KnifeFan")==2)
  click("Ambush")
  assert(count("AmbushStep")==1 and count("Warden")==0 and count("KnifeFan")==0)
  click("Barrage")
  assert(count("ShadowPool")==2 and count("AmbushStep")==0 and count("Warden")==2)
  click("Hints")
  assert(ui.find("Text").enabled)
  assert(count("ShadowPool")==0)
  click("Chillhowl")
  click("Starting Map")
  assert(count("WardenHall")==0 and count("Frosthall")==1)
end
