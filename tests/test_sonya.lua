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
  click("Positioning")
  assert(count("WardenHall")==1 and count("Warden")==1 and count("KnifeFan")==0)
  click("Mechanics Preview")
  click("Knives")
  click("Positioning")
  assert(count("KnifeFan")==1)
  click("Ambush")
  assert(count("AmbushStep")==1 and count("Warden")==0 and count("KnifeFan")==0)
  click("Barrage")
  assert(count("ShadowPool")==1 and count("AmbushStep")==0 and count("Warden")==1)
  click("Back to Hints")
  click("Positioning")
  assert(count("ShadowPool")==0)
  click("Chillhowl")
  click("Positioning")
  assert(count("WardenHall")==0 and count("Frosthall")==1)
end
