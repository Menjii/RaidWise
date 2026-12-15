local _, addon = ...
local g=addon.guide
local f=CreateFrame("Frame","RaidWiseGuideFrame",UIParent,"BackdropTemplate")
f:Hide()
f:SetSize(650,520)
f:SetPoint("CENTER")
f:SetFrameStrata("DIALOG")
f:SetClampedToScreen(true)
f:EnableMouse(true)
f:SetMovable(true)
f:RegisterForDrag("LeftButton")
f:SetScript("OnDragStart",f.StartMoving)
f:SetScript("OnDragStop",f.StopMovingOrSizing)
f:SetBackdrop({bgFile="Interface/Buttons/WHITE8X8",edgeFile="Interface/Buttons/WHITE8X8",edgeSize=1})
f:SetBackdropColor(.056,.067,.088,.99)
f:SetBackdropBorderColor(.72,.53,.27)
table.insert(UISpecialFrames,"RaidWiseGuideFrame")
local function label(x,y,w,font)
  local l=f:CreateFontString(nil,"OVERLAY",font or "GameFontHighlight")
  l:SetPoint("TOPLEFT",x,-y)
  l:SetWidth(w)
  l:SetJustifyH("LEFT")
  return l
end
local function band(x,y,w,h,r,b,c)
  local t=f:CreateTexture(nil,"BACKGROUND")
  t:SetPoint("TOPLEFT",x,-y)
  t:SetSize(w,h)
  t:SetColorTexture(r,b,c,1)
  return t
end
local function button(x,y,w,caption,action)
  local b=CreateFrame("Button",nil,f,"UIPanelButtonTemplate")
  b:SetPoint("TOPLEFT",x,-y)
  b:SetSize(w,28)
  b:SetText(caption)
  b:SetScript("OnClick",action)
  return b
end
local close=CreateFrame("Button",nil,f,"UIPanelCloseButton")
close:SetPoint("TOPRIGHT",-4,-4)
close:SetScript("OnClick",function() f:Hide() end)
label(25,19,580,"GameFontNormalSmall"):SetText("RAIDWISE     /     "..g.raid)
label(25,40,310,"GameFontNormalHuge"):SetText(g.title)
local mode=label(334,50,280,"GameFontHighlight")
mode:SetJustifyH("RIGHT")
band(25,80,600,1,.48,.36,.19)
local body=label(28,139,590)
body:SetSpacing(3)
local rule=band(25,435,600,1,.48,.36,.19)
local foot=label(26,450,345,"GameFontHighlightSmall")
local full,role,phase=false,1,1
local tabs,toggle,position={},nil,nil
local map=addon.CreateMap(f)
local viewingMap=false
local function refresh()
  local data=full and g.phases or g.roles
  local index=full and phase or role
  for i,b in ipairs(tabs) do
    if data[i] then
      b:Show()
      b:SetText(full and data[i].name or data[i][1])
      b:SetEnabled(i~=index)
    else b:Hide() end
  end
  local rows={}
  local function add(pair)
    rows[#rows+1]="|cffffcf80"..pair[1].."|r\n"..pair[2]
  end
  if full then
    mode:SetText("Full tactic   /   "..data[phase].range)
    for _,pair in ipairs(data[phase].rows) do add(pair) end
  else
    mode:SetText("Pre-pull hints")
    for _,pair in ipairs(g.hints) do add(pair) end
    add(g.roles[role])
  end
  body:SetText(table.concat(rows,"\n\n"))
  body:SetShown(not viewingMap)
  if viewingMap then map:Draw(full and phase or 1,not full and role) else map:Hide() end
  position:SetText(viewingMap and "Show Text" or "Positioning")
  local y=viewingMap and 420 or math.max(420,math.ceil(body:GetStringHeight())+162)
  rule:ClearAllPoints()
  rule:SetPoint("TOPLEFT",25,-y)
  foot:SetWidth(226)
  foot:ClearAllPoints()
  foot:SetPoint("TOPLEFT",26,-y-21)
  foot:SetText(full and "Choose a phase above." or "Full tactic reveals all phases.")
  position:ClearAllPoints()
  position:SetPoint("TOPLEFT",253,-y-13)
  toggle:ClearAllPoints()
  toggle:SetPoint("TOPRIGHT",-25,-y-13)
  toggle:SetText(full and "Back to Hints" or "Show Full Tactic")
  f:SetSize(650,y+55)
  f:SetScale(math.min(1,UIParent:GetWidth()/680,UIParent:GetHeight()/(y+80)))
end
for i=1,4 do
  local n=i
  tabs[i]=button(25+(i-1)*152,94,144,"",function()
    if full then phase=n else role=n end
    refresh()
  end)
end
position=button(253,430,148,"",function()
  viewingMap=not viewingMap
  refresh()
end)
toggle=button(420,430,190,"",function()
  viewingMap=false
  full=not full
  phase=1
  refresh()
end)
f:RegisterEvent("PLAYER_REGEN_DISABLED")
f:SetScript("OnEvent",function() f:Hide() end)
SLASH_RAIDWISE1="/raidwise"
SlashCmdList.RAIDWISE=function()
  if f:IsShown() then f:Hide() return end
  if InCombatLockdown() then return end
  viewingMap=false
  full,phase=false,1
  f:Show()
  refresh()
end
