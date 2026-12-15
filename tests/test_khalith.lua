return function(ui)
  local function check(view)
    local counts={}
    for _,o in ipairs(ui.objects) do
      if o.path and o:visible() then
        local name=o.path:match("/Media/(%w+).tga$")
        if name then counts[name]=(counts[name] or 0)+1 end
      end
    end
    assert(counts.WebbedHall==1 and counts.Arrax==1 and counts.Khalith==1)
    assert(not counts.Grove and not counts.Den)
    assert(counts.KiteLoop==(view==2 and 1 or nil))
    assert(counts.SilkTrap==(view==3 and 1 or nil))
    assert(counts.Ranged==(view==3 and 4 or 5))
  end
  local click=ui.click
  click("Barrow Deeps")
  click("Khalith")
  click("Ranged")
  click("Positioning")
  check(1)
  assert(not ui.find("FIXATE","Label"))
  click("Show Full Tactic")
  click("Positioning")
  check(1)
  click("2 - Fixate")
  check(2)
  assert(ui.find("FIXATE","Label"))
  click("3 - Rescue")
  check(3)
  click("Back to Hints")
  click("Positioning")
  check(1)
  click("Del'lynar Songwood")
  assert(not ui.find("Positioning"))
end
