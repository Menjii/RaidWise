return function(ui)
  local function check(view)
    local counts={}
    for _,o in ipairs(ui.objects) do
      if o.path and o:visible() then
        local name=o.path:match("/Media/(%w+).tga$")
        if name then counts[name]=(counts[name] or 0)+1 end
      end
    end
    assert(counts.WebbedHall==1 and counts.Arrax==2 and counts.Khalith==2)
    assert(not counts.Grove and not counts.Den)
    assert(counts.KiteLoop==(view==2 and 1 or nil))
    assert(counts.SilkTrap==(view==3 and 2 or nil))
    assert(counts.Ranged==(view==3 and 4 or 5))
  end
  local click=ui.click
  click("Barrow Deeps")
  click("Khalith")
  click("Ranged")
  click("Starting Map")
  check(1)
  assert(not ui.find("FIXATE","Label"))
  click("Full Tactic")
  assert(ui.find("Text").enabled)
  check(1)
  click("2 - Fixate")
  check(2)
  assert(ui.find("FIXATE","Label"))
  click("3 - Rescue")
  check(3)
  click("Hints")
  assert(ui.find("Text").enabled)
  check(1)
  click("Sonya Darkhallow")
  assert(ui.find("Starting Map"))
end
