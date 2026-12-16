return function(ui)
  local function count(name)
    local n=0
    for _,obj in ipairs(ui.objects) do
      if obj.path=="Interface/AddOns/RaidWise/Media/"..name..".tga" then n=n+1 end
    end
    return n
  end
  assert(count("Den")==0 and count("Frosthall")==0)
  ui.click("Starting Map")
  assert(count("Den")==1 and count("Frosthall")==0)
  ui.click("Barrow Deeps")
  ui.click("Starting Map")
  assert(count("Frosthall")>0 and count("WardenHall")==0)
  local total=#ui.objects
  ui.click("Onyxia's Lair")
  ui.click("Starting Map")
  assert(#ui.objects==total and ui.find("Starting positions","Label"))
  ui.click("Barrow Deeps")
  ui.click("Starting Map")
  assert(#ui.objects==total and ui.find("Opening spread","Label"))
end
