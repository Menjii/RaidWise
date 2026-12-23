return function(ui)
  local click=ui.click
  local function check(n)
    local counts={}
    for _,o in ipairs(ui.objects) do
      if o.path and o:visible() then
        local name=o.path:match("/Media/(%w+).tga$")
        if name then counts[name]=(counts[name] or 0)+1 end
      end
    end
    assert(counts.Grove==1 and counts.Elder==(n==4 and 1 or 2) and not counts.Geode)
    assert(counts.Tank==2 and counts.Healer==3 and counts.Melee==4 and counts.Ranged==5)
    for i,name in ipairs({"Fire","Wind","Water","Earth"}) do
      assert(counts["Totem"..name]==(i<=n and 2 or nil))
      assert((ui.find(i..". "..name,"Label")~=nil)==(i<=n))
    end
  end
  click("Barrow Deeps")
  click("Elder Tangleclaw")
  click("Starting Map")
  check(0)
  assert(not ui.find("Chain Lightning","Label"))
  click("Full Tactic")
  assert(ui.find("Text").enabled)
  check(0)
  click("2 - Totems")
  check(2)
  click("3 - Resurgence")
  check(4)
  click("Wind last")
  for i,name in ipairs({"Fire","Water","Earth","Wind"}) do
    assert(ui.find(i..". "..name,"Label"))
  end
  assert(not ui.find("2. Wind","Label"))
  click("Hints")
  assert(ui.find("Text").enabled)
  check(0)
end
