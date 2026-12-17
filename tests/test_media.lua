return function(ui)
  local visited={}
  for i,raid in ipairs(ui.addon.raids) do
    if i>1 then ui.click(raid.name) end
    for j,g in ipairs(raid.bosses) do
      if j==9 then ui.click(">") elseif j>1 then ui.click(g.short or g.title) end
      ui.click("Starting Map")
      ui.click(g.preview and "Mechanics Preview" or "Full Tactic")
      for n,phase in ipairs(g.phases) do
        if n>1 then ui.click(phase.name) end
        local icons={}
        for _,obj in ipairs(ui.objects) do
          if obj.path and obj:visible() and obj.points and obj.points.TOPLEFT and obj.points.TOPLEFT[1]>=376 then
            icons[obj.path]=true
          end
          local path=obj.path and obj.path:match("^Interface/AddOns/RaidWise/(.+)$")
          if path and obj:visible() and not visited[path] then
            local file=assert(io.open(path,"rb"))
            file:close()
            visited[path]=true
          end
        end
        if raid.name=="Barrow Deeps" then
          local legend=assert(g.mapLegend[n],phase.name)
          assert(#legend>0 and #legend<=4)
          for _,entry in ipairs(legend) do
            assert(icons["Interface/AddOns/RaidWise/Media/"..entry[1]..".tga"],entry[1])
            assert(ui.find(entry[2],"Label"),entry[2])
          end
        end
      end
    end
  end
  assert(visited["Media/Den.tga"] and visited["Media/WardenHall.tga"])
end
