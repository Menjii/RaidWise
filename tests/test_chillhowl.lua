return function(ui)
  local function check(view,expected)
    local counts={}
    for _,o in ipairs(ui.objects) do
      if o.path and o:visible() then
        local name=o.path:match("/Media/(%w+).tga$")
        if name then counts[name]=(counts[name] or 0)+1 end
      end
    end
    assert(counts.Frosthall==1 and counts.FrostBeast==1 and not counts.Den)
    assert(counts.Tank==3 and counts.Healer==3 and counts.Melee==4 and counts.Ranged==4)
    assert((counts.Focus or 0)==expected)
    assert(counts.Smash==(view==2 and 1 or nil))
    assert(counts.IcePatch==(view==3 and 1 or nil))
  end
  local click=ui.click
  click("Barrow Deeps")
  click("Positioning")
  check(1,3)
  assert(not ui.find("2 - Run out") and not ui.find("Furious Smash","Label"))
  click("Ranged")
  check(1,4)
  click("Show Full Tactic")
  click("Positioning")
  check(1,0)
  click("2 - Run out")
  check(2,0)
  click("3 - Reset")
  check(3,0)
  click("Back to Hints")
  click("Positioning")
  check(1,4)
  click("Onyxia's Lair")
  click("Positioning")
  assert(ui.find("Starting positions","Label"))
end
