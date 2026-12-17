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
        for _,obj in ipairs(ui.objects) do
          local path=obj.path and obj.path:match("^Interface/AddOns/RaidWise/(.+)$")
          if path and obj:visible() and not visited[path] then
            local file=assert(io.open(path,"rb"))
            file:close()
            visited[path]=true
          end
        end
      end
    end
  end
  assert(visited["Media/Den.tga"] and visited["Media/WardenHall.tga"])
end
