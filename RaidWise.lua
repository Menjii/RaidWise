local _, addon = ...
local root=CreateFrame("Frame","RaidWiseGuideFrame",UIParent,"BackdropTemplate")
root:Hide()
root:SetSize(894,555)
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
f:SetPoint("TOPLEFT",244,0)
f:SetPoint("BOTTOMRIGHT")
local J=addon.journal
local layout=J.decorate(root,f)
local function button(...) return J.button(f,...) end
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

local raids,encounters,tabs={},{},{}
for i,r in ipairs(addon.raids) do
  local n=i
  raids[i]=button(-225,46+i*41,206,r.name,function() choose(n,1) end)
end

for i=1,8 do
  local n=i
  encounters[i]=button(-225,199+(i-1)*35,206,"",function() choose(raid,n) end,"list",n)
end
local notesButton=button(-225,507,206,"Personal Notes",function()
  writing=not writing
  viewingMap=false
  refresh()
end)

-- Render the client creature model. The icon remains if model data is unavailable.
local portrait=CreateFrame("PlayerModel",nil,f)
portrait:SetPoint("TOPLEFT",25,-21)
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
local heading=J.text(f,112,21,420,12,{.97,.78,.47})
local title=J.text(f,112,39,438,23)
local mode=J.text(f,112,72,360,13)
local foot=J.text(f,18,515,226,12)
local map=addon.CreateMap(f)
local scroll=CreateFrame("ScrollFrame",nil,f,"UIPanelScrollFrameTemplate")
scroll:SetPoint("TOPLEFT",44,-198)
scroll:SetSize(530,267)
local editor=CreateFrame("EditBox",nil,scroll)
editor:SetSize(526,267)
editor:SetMultiLine(true)
editor:SetAutoFocus(false)
editor:SetFontObject(GameFontHighlight)
editor:SetFont(STANDARD_TEXT_FONT,15,"")
editor:SetTextColor(.20,.12,.07)
editor:SetShadowOffset(0,0)
editor:SetMaxLetters(3000)
scroll:SetScrollChild(editor)
editor:SetScript("OnEscapePressed",function(self) self:ClearFocus() end)
editor:SetScript("OnTextChanged",function(self,user)
  if user and writing then RaidWiseNotes[g.title]=self:GetText() end
end)
editor:SetScript("OnCursorChanged",function(_,x,y,w,h)
  local top=scroll:GetVerticalScroll()
  if -y<top then scroll:SetVerticalScroll(-y)
  elseif -y+h>top+267 then scroll:SetVerticalScroll(-y+h-267) end
end)
local function anchor(widget,x,y)
  widget:ClearAllPoints()
  widget:SetPoint("TOPLEFT",x,-y)
end
for i=1,4 do
  local n=i
  tabs[i]=button(12+(i-1)*158,108,152,"",function()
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
end,"primary")
refresh=function()
  setPortrait()
  heading:SetText(g.raid)
  title:SetText(g.title)
  for i,b in ipairs(raids) do b:Select(i==raid) end
  for i,b in ipairs(encounters) do
    local entry=addon.raids[raid].bosses[i]
    b:SetShown(entry~=nil)
    if entry then
      b:SetText(entry.short or entry.title)
      b:Select(i==boss)
    end
  end
  notesButton:SetText(writing and "Back to Guide" or "Personal Notes")
  local data=full and g.phases or g.roles
  local index=full and phase or role
  for i,b in ipairs(tabs) do
    if not writing and data[i] and #data>1 then
      b:Show()
      b:SetText(full and data[i].name or data[i][1])
      b:Select(i==index)
    else b:Hide() end
  end
  local rows={}
  local function add(pair)
    rows[#rows+1]=pair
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
  local y=layout(raid,rows,compact,not full and not writing,viewingMap)
  scroll:SetShown(writing)
  if writing then
    editor:SetText(RaidWiseNotes[g.title] or "")
    editor:SetCursorPosition(0)
    scroll:SetVerticalScroll(0)
    editor:SetFocus()
  else editor:ClearFocus() end
  if viewingMap then map:Draw(full and phase or 1,not full and role,g) else map:Hide() end
  position:SetShown(g.hasMap==true and not writing)
  position:SetText(viewingMap and "Show Text" or "Positioning")
  anchor(foot,18,y+9)
  anchor(notesButton,-225,y)
  foot:SetWidth(g.hasMap and 222 or 380)
  foot:SetText(writing and "Up to 3000 characters." or
    (g.preview and g.hasMap and "Unverified positioning.") or (g.preview and "Preview based on abilities. Strategy not yet confirmed.") or
    (full and (#data>1 and "Choose a phase above." or "Review with your raid leader.")) or "Full tactic reveals mechanics.")
  anchor(position,281,y)
  anchor(toggle,448,y)
  toggle:SetText(writing and "Done" or full and "Back to Hints" or g.preview and "Mechanics Preview" or "Show Full Tactic")
  root:SetSize(894,y+48)
  root:SetScale(math.min(1,UIParent:GetWidth()/918,UIParent:GetHeight()/(y+80)))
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
