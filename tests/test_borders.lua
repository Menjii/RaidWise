return function(ui)
  local function check(parent)
    for _,t in ipairs(ui.objects) do
      if t.parent==parent and t.layer=="BACKGROUND" and t.level==2 then
        local a,b=t.points.TOPLEFT,t.points.BOTTOMRIGHT
        local pixel=ui.height/ui.pixels/ui.root.scale
        assert(math.abs(a[1]-pixel)<0.00001)
        assert(a[1]==-a[2] and b[1]==-a[1] and b[2]==a[1])
        return
      end
    end
    error("Missing border fill")
  end
  ui.click("Barrow Deeps")
  ui.click("Amethrax")
  ui.click("Show Full Tactic")
  ui.click("2 - Move")
  ui.click("Positioning")
  for _,dims in ipairs({{900,720},{720,1080},{480,720}}) do
    ui.height,ui.pixels=unpack(dims)
    ui.event("UI_SCALE_CHANGED")
    ui.event("DISPLAY_SIZE_CHANGED")
    check(ui.root)
    for _,name in ipairs({"Personal Notes","2 - Move","Amethrax","Show Text","Back to Hints"}) do
      check(assert(ui.find(name)))
    end
  end
end
