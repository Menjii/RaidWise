local _,addon=...
local J=addon.journal
local roles={"Tank","Healer","Melee","Ranged"}
local labels={"Tank","Healer","Melee DPS","Ranged DPS"}
local advice={
  "Face Onyxia toward the far wall. Keep your back to the wall.",
  "Hold the middle distance. Keep both the tank and your flank in range.",
  "Take the inner flank beside the wings. Avoid the head and tail.",
  "Use the outer flank. Stay spread and keep away from the egg nests."
}
local phases={"Starting positions","Air phase","After landing"}
local notes={
  "Only the tank stands in front. Melee take the inner flanks. Ranged stay farther out.",
  "Step sideways out of Deep Breath. Its direction varies. Split the two guards near the entrance and avoid Blast Nova.",
  "Let the tank turn Onyxia first. After fear, leave the lava cracks and return to a safe flank."
}

-- Coordinates in the 376-unit square refer to the centre of each icon.
function addon.CreateMap(parent)
  local map=CreateFrame("Frame",nil,parent)
  map:SetPoint("TOPLEFT",20,-158)
  map:SetSize(610,376)
  map:Hide()
  local function art(frame,name,x,y,size,layer)
    local t=frame:CreateTexture(nil,layer or "ARTWORK")
    t:SetPoint("TOPLEFT",x-size/2,-y+size/2)
    t:SetSize(size,size)
    J.art(t,name)
    return t
  end
  local function caption(frame,x,y,w,s,size)
    local l=J.text(frame,x,y,w,size or 13,nil,"CENTER")
    l:SetShadowOffset(1,-1)
    addon.bindLabel(l,s)
    return l
  end
  local rings={}
  local function pin(frame,id,x,y,size)
    local ring=art(frame,"Focus",x,y,size+12,"BORDER")
    rings[#rings+1]={ring,id}
    art(frame,roles[id],x,y,size)
  end

  -- Build only the encounter being viewed. Reuse its frames on later visits.
  local function createOnyxia()
    local den=CreateFrame("Frame",nil,map)
    den:SetAllPoints()
    art(den,"Den",188,188,376,"BACKGROUND")
    caption(den,118,348,140,"ENTRANCE",12)
    local ground=CreateFrame("Frame",nil,map)
    local air=CreateFrame("Frame",nil,map)
    ground:SetAllPoints()
    air:SetAllPoints()
    art(ground,"Sweep",188,188,376,"BACKGROUND")
    art(ground,"Drake",188,148,136,"BORDER")
    caption(ground,142,213,92,"ONYXIA",12)
    pin(ground,1,188,51,30)
    art(air,"Breath",188,188,376,"BACKGROUND")
    caption(air,123,50,130,"ONYXIA",12)
    caption(air,120,204,136,"Deep Breath",12)
    for _,side in ipairs({-1,1}) do
      pin(ground,3,188+side*64,155,30)
      pin(ground,4,188+side*120,115,30)
      pin(ground,4,188+side*128,192,30)
      pin(ground,2,188+side*75,236,30)
      pin(air,4,188+side*88,85,30)
      pin(air,2,188+side*121,138,30)
      pin(air,3,188+side*86,229,30)
      pin(air,1,188+side*76,292,30)
      art(air,"Guard",188+side*79,261,27)
    end
    return {den,ground,air}
  end

  local cache={}
  local dividerY=151
  local legendY,legendStep=dividerY+17,24
  local function addLegend(frame,entries)
    for j,entry in ipairs(entries) do
      local y=legendY+(j-1)*legendStep
      art(frame,entry[1],407,y,20)
      addon.bindLabel(J.text(frame,427,y-6,175,13,{.98,.79,.46}),entry[2])
    end
  end
  local active
  local function showPhase(guide,phase)
    if active~=guide then
      if active then
        for _,frame in ipairs(cache[active]) do frame:Hide() end
      end
      active=guide
    end
    local frames=cache[guide]
    if not frames then
      if guide==addon.guide then
        frames=createOnyxia()
        -- Ground and landing share the same drawing and legend.
        addLegend(frames[2],guide.mapLegend[1])
        addLegend(frames[3],guide.mapLegend[2])
      else
        frames={}
        for i=1,math.max(#guide.phases,guide.startingMap or 1) do
          frames[i]=CreateFrame("Frame",nil,map)
          frames[i]:SetAllPoints()
        end
        guide.drawings(art,caption,pin,frames)
        -- Legend entries share their phase frame's visibility and lifetime.
        for index,entries in pairs(guide.mapLegend or {}) do
          addLegend(frames[index],entries)
        end
      end
      cache[guide]=frames
    end
    if guide==addon.guide then
      local den,ground,air=unpack(frames)
      den:Show()
      ground:SetShown(phase~=2)
      air:SetShown(phase==2)
    else
      for i,frame in ipairs(frames) do frame:SetShown(i==phase) end
    end
  end
  local gold={.98,.79,.46}
  local title=J.text(map,393,10,212,17,gold)
  local roleLabels={}
  for i,name in ipairs(labels) do
    local y=49+(i-1)*26
    pin(map,i,407,y,20)
    roleLabels[i]=J.text(map,427,y-6,175,12)
    addon.bindLabel(roleLabels[i],name)
  end
  J.box(map,393,dividerY,203,1,{.51,.37,.22})
  local key=J.text(map,393,dividerY+16,210,13,gold)
  local note=J.text(map,393,dividerY+45,209,14)
  note:SetSpacing(3)
  addon.bindLabel(J.text(map,393,350,210,12,{.77,.73,.68}),"Example only. Not live positions.")
  function map:Draw(phase,role,guide)
    if role and guide.startingMap then phase=guide.startingMap end
    showPhase(guide,phase)
    for _,pair in ipairs(rings) do pair[1]:SetShown(role==pair[2]) end
    for i,l in ipairs(roleLabels) do
      if i==role then l:SetTextColor(1,.86,.46) else l:SetTextColor(.96,.89,.73) end
    end
    local legend=guide.mapLegend and guide.mapLegend[phase]
    key:SetShown(not legend)
    note:ClearAllPoints()
    note:SetPoint("TOPLEFT",393,-(legend and legendY+legendStep*#legend or dividerY+45))
    if guide.mapText then
      local copy=guide.mapText[phase]
      addon.write(title,addon.L(copy[1]))
      if not legend then addon.write(key,addon.L(role and guide.hintKey or copy[2])) end
      addon.write(note,addon.L(role and guide.roles[role][2] or copy[3]))
      self:Show()
      return
    end
    addon.write(title,addon.L(phases[phase]))
    addon.write(note,addon.L(advice[role] or notes[phase]))
    self:Show()
  end
  return map
end
