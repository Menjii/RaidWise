local _, addon = ...
-- Coordinates are relative to the diagram, with the entrance at the bottom.
function addon.CreateMap(parent)
  local map=CreateFrame("Frame",nil,parent)
  map:SetPoint("TOPLEFT",25,-135)
  map:SetSize(600,280)
  map:Hide()
  local function rect(frame,x,y,w,h,r,g,b)
    local t=frame:CreateTexture(nil,"BACKGROUND")
    t:SetPoint("TOPLEFT",x,-y)
    t:SetSize(w,h)
    t:SetColorTexture(r,g,b,1)
  end
  local function text(frame,x,y,w,value,center)
    local l=frame:CreateFontString(nil,"OVERLAY","GameFontHighlight")
    l:SetPoint("TOPLEFT",x,-y)
    l:SetWidth(w)
    l:SetJustifyH(center and "CENTER" or "LEFT")
    l:SetSpacing(3)
    l:SetText(value)
    return l
  end
  rect(map,0,0,330,276,.032,.039,.055)
  for y=0,244,4 do
    local radius=math.floor(153*math.sqrt(1-((y-122)/124)^2))
    rect(map,165-radius,y+9,2*radius,4,.15,.115,.106)
  end
  text(map,0,255,330,"|cffd2b58bENTRANCE|r",true)
  local ground=CreateFrame("Frame",nil,map)
  local air=CreateFrame("Frame",nil,map)
  ground:SetAllPoints()
  air:SetAllPoints()
  local colors={"75bdff","6be3a1","ffc569","d5a5ff"}
  local marks={}
  local function marker(frame,x,y,id)
    local label=text(frame,x-21,y-8,42,"",true)
    marks[#marks+1]={label,id}
  end
  marker(ground,165,36,1)
  text(ground,124,54,82,"|cffff9776^\nONYXIA|r",true)
  rect(ground,152,95,26,113,.32,.115,.10)
  text(ground,137,156,56,"Tail",true)
  for _,side in ipairs({-1,1}) do
    marker(ground,165+side*68,87,3)
    marker(ground,165+side*106,122,4)
    marker(ground,165+side*78,164,2)
    text(ground,135+side*102,193,60,"|cffc9967bEggs|r",true)
  end
  rect(air,139,14,52,236,.36,.115,.10)
  text(air,119,38,92,"ONYXIA\nv",true)
  text(air,95,112,140,"<     MOVE     >",true)
  for _,side in ipairs({-1,1}) do
    marker(air,165+side*83,62,4)
    marker(air,165+side*113,104,2)
    marker(air,165+side*86,149,3)
    marker(air,165+side*66,187,1)
    text(air,135+side*66,200,60,"Guard",true)
  end
  local title=text(map,351,7,246,"")
  text(map,351,37,246,"|cff75bdffT  Tank|r        |cff6be3a1H  Healer|r\n|cffffc569M  Melee|r     |cffd5a5ffR  Ranged|r")
  local note=text(map,351,90,246,"")
  text(map,351,249,246,"|cffb4b8c2Example only - not live positions.|r")
  local tips={
    "Face Onyxia toward the far wall. Only the main tank stands in front.\n\nUse either flank. Keep clear of the tail and the eggs.",
    "Red shows one possible Deep Breath path. The direction changes. Move across the path to get clear.\n\nSpread out. Split the guards near the entrance and leave Blast Nova range.",
    "Let the tank turn Onyxia back toward the wall before moving in.\n\nAfter fear, avoid lava cracks and return to the nearest safe flank."
  }
  function map:Draw(phase,role)
    ground:SetShown(phase~=2)
    air:SetShown(phase==2)
    for _,m in ipairs(marks) do
      local id=m[2]
      local key=({"T","H","M","R"})[id]
      m[1]:SetText("|cff"..colors[id]..(role==id and "["..key.."]" or key).."|r")
    end
    title:SetText("|cffffcf80"..({"Starting positions","Air phase","After landing"})[phase].."|r")
    note:SetText(tips[phase])
    self:Show()
  end
  return map
end
