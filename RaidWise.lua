local _, addon = ...
local root=CreateFrame("Frame","RaidWiseGuideFrame",UIParent,"BackdropTemplate")
root:Hide()
root:SetSize(865,520)
root:SetPoint("CENTER")
root:SetFrameStrata("DIALOG")
root:SetClampedToScreen(true)
root:EnableMouse(true)
root:SetMovable(true)
root:RegisterForDrag("LeftButton")
root:SetScript("OnDragStart",root.StartMoving)
root:SetScript("OnDragStop",root.StopMovingOrSizing)
root:SetBackdrop({bgFile="Interface/Buttons/WHITE8X8",edgeFile="Interface/Buttons/WHITE8X8",edgeSize=1})
root:SetBackdropColor(.056,.067,.088,.99)
root:SetBackdropBorderColor(.72,.53,.27)
table.insert(UISpecialFrames,"RaidWiseGuideFrame")
local f=CreateFrame("Frame",nil,root)
f:SetPoint("TOPLEFT",215,0)
f:SetPoint("BOTTOMRIGHT")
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
close:SetScript("OnClick",function() root:Hide() end)
local raid,boss,role,phase=1,1,1,1
local full,viewingMap,writing=false,false,false
local g=addon.guide
local refresh
local function reset()
  full,viewingMap,writing,phase=false,false,false,1
end
local function choose(r,b)
  raid,boss=r,b
  g=addon.raids[r].bosses[b]
  reset()
  if root:IsShown() then refresh() end
end

-- The browser occupies the left 215 units of the root frame.
band(-1,15,1,440,.39,.30,.18)
label(-199,22,183,"GameFontNormalSmall"):SetText("RAIDWISE   /   RAIDS")
local raids,encounters,tabs={},{},{}
for i,r in ipairs(addon.raids) do
  local n=i
  raids[i]=button(-202,22+i*32,189,r.name,function() choose(n,1) end)
end
label(-199,135,182,"GameFontNormalSmall"):SetText("ENCOUNTERS")
for i=1,8 do
  local n=i
  encounters[i]=button(-202,156+(i-1)*32,189,"",function() choose(raid,n) end)
end
local notesButton=button(-202,425,189,"Personal Notes",function()
  writing=not writing
  viewingMap=false
  refresh()
end)

-- Render the client creature model. The icon remains if model data is unavailable.
local portrait=CreateFrame("PlayerModel",nil,f)
portrait:SetPoint("TOPLEFT",16,-7)
portrait:SetSize(68,68)
local fallback=f:CreateTexture(nil,"ARTWORK")
fallback:SetPoint("CENTER",portrait,"CENTER")
fallback:SetSize(46,46)
fallback:SetTexture("Interface/Icons/INV_Misc_MonsterHead_01")
local function zoom(self)
  if self.SetPortraitZoom then self:SetPortraitZoom(1) end
  fallback:Hide()
end
portrait:SetScript("OnModelLoaded",zoom)
local shownNpc
local function setPortrait()
  if shownNpc==g.npc then return end
  shownNpc=g.npc
  portrait:ClearModel()
  fallback:Show()
  if portrait.SetCreature then pcall(portrait.SetCreature,portrait,g.npc) end
end
local heading=label(94,16,480,"GameFontNormalSmall")
local title=label(94,37,390,"GameFontNormalLarge")
local mode=label(413,46,196,"GameFontHighlightSmall")
mode:SetJustifyH("RIGHT")
band(25,80,600,1,.48,.36,.19)
local body=label(28,139,590)
body:SetSpacing(3)
local rule=band(25,435,600,1,.48,.36,.19)
local foot=label(26,450,226,"GameFontHighlightSmall")
local map=addon.CreateMap(f)
local scroll=CreateFrame("ScrollFrame",nil,f,"UIPanelScrollFrameTemplate")
scroll:SetPoint("TOPLEFT",30,-144)
scroll:SetSize(555,249)
local editor=CreateFrame("EditBox",nil,scroll)
editor:SetSize(550,249)
editor:SetMultiLine(true)
editor:SetAutoFocus(false)
editor:SetFontObject(GameFontHighlight)
editor:SetMaxLetters(3000)
scroll:SetScrollChild(editor)
editor:SetScript("OnEscapePressed",function(self) self:ClearFocus() end)
editor:SetScript("OnTextChanged",function(self,user)
  if user and writing then RaidWiseNotes[g.title]=self:GetText() end
end)
editor:SetScript("OnCursorChanged",function(_,x,y,w,h)
  local top=scroll:GetVerticalScroll()
  if -y<top then scroll:SetVerticalScroll(-y)
  elseif -y+h>top+249 then scroll:SetVerticalScroll(-y+h-249) end
end)
local function anchor(widget,x,y)
  widget:ClearAllPoints()
  widget:SetPoint("TOPLEFT",x,-y)
end
for i=1,4 do
  local n=i
  tabs[i]=button(25+(i-1)*152,94,144,"",function()
    if full then phase=n else role=n end
    refresh()
  end)
end
local position=button(253,430,148,"Positioning",function()
  viewingMap=not viewingMap
  refresh()
end)
local toggle=button(420,430,190,"",function()
  if writing then writing=false
  else full=not full; phase=1 end
  viewingMap=false
  refresh()
end)
refresh=function()
  setPortrait()
  heading:SetText(g.raid)
  title:SetText(g.title)
  for i,b in ipairs(raids) do b:SetEnabled(i~=raid) end
  for i,b in ipairs(encounters) do
    local entry=addon.raids[raid].bosses[i]
    b:SetShown(entry~=nil)
    if entry then
      b:SetText(entry.short or entry.title)
      b:SetEnabled(i~=boss)
    end
  end
  notesButton:SetText(writing and "Back to Guide" or "Personal Notes")
  local data=full and g.phases or g.roles
  local index=full and phase or role
  for i,b in ipairs(tabs) do
    if not writing and data[i] and #data>1 then
      b:Show()
      b:SetText(full and data[i].name or data[i][1])
      b:SetEnabled(i~=index)
    else b:Hide() end
  end
  local rows={}
  local function add(pair)
    rows[#rows+1]="|cffffcf80"..pair[1].."|r\n"..pair[2]
  end
  if writing then
    mode:SetText("Personal Notes")
    add({"Private to this character","Type below. Your notes are saved automatically."})
  elseif full then
    mode:SetText(g.preview and "Mechanics Preview" or "Full tactic / "..data[phase].range)
    for _,pair in ipairs(data[phase].rows) do add(pair) end
  else
    mode:SetText("Pre-pull hints")
    for _,pair in ipairs(g.hints) do add(pair) end
    add(g.roles[role])
  end
  local compact=writing or #data==1
  local top=compact and 97 or 139
  anchor(body,28,top)
  body:SetText(table.concat(rows,"\n\n"))
  body:SetShown(not viewingMap)
  scroll:SetShown(writing)
  if writing then
    editor:SetText(RaidWiseNotes[g.title] or "")
    editor:SetCursorPosition(0)
    scroll:SetVerticalScroll(0)
    editor:SetFocus()
  else editor:ClearFocus() end
  if viewingMap then map:Draw(full and phase or 1,not full and role) else map:Hide() end
  position:SetShown(g.hasMap==true and not writing)
  position:SetText(viewingMap and "Show Text" or "Positioning")
  local y=420
  if not viewingMap then y=math.max(y,math.ceil(body:GetStringHeight())+top+23) end
  anchor(rule,25,y)
  anchor(foot,26,y+20)
  foot:SetWidth(g.hasMap and 222 or 380)
  foot:SetText(writing and "Up to 3000 characters." or
    (g.preview and "Preview based on abilities. Strategy not yet confirmed.") or
    (full and (#data>1 and "Choose a phase above." or "Review with your raid leader.")) or "Full tactic reveals mechanics.")
  anchor(position,253,y+13)
  anchor(toggle,420,y+13)
  toggle:SetText(writing and "Done" or full and "Back to Hints" or g.preview and "Mechanics Preview" or "Show Full Tactic")
  root:SetSize(865,y+55)
  root:SetScale(math.min(1,UIParent:GetWidth()/890,UIParent:GetHeight()/(y+80)))
end
root:SetScript("OnHide",function() editor:ClearFocus(); shownNpc=nil; reset() end)
local current
local function detect()
  local name,kind,_,_,_,_,_,id=GetInstanceInfo()
  local r
  if kind=="raid" then
    if id==249 or name=="Onyxia's Lair" then r=1
    elseif name=="Barrow Deeps" or name=="The Barrow Deeps" then r=2 end
  end
  if r and r~=current then choose(r,1) end
  current=r
end
for _,event in ipairs({"ADDON_LOADED","PLAYER_ENTERING_WORLD","ZONE_CHANGED_NEW_AREA","PLAYER_REGEN_DISABLED"}) do
  root:RegisterEvent(event)
end
root:SetScript("OnEvent",function(_,event,name)
  if event=="ADDON_LOADED" then
    if name=="RaidWise" then RaidWiseNotes=RaidWiseNotes or {} end
  elseif event=="PLAYER_REGEN_DISABLED" then root:Hide()
  else detect() end
end)
SLASH_RAIDWISE1="/raidwise"
SlashCmdList.RAIDWISE=function()
  if root:IsShown() then root:Hide() return end
  if InCombatLockdown() then return end
  detect()
  reset()
  root:Show()
  refresh()
end
