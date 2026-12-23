local _, addon = ...
local L=addon.L
local root=CreateFrame("Frame","RaidWiseGuideFrame",UIParent)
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

local pageSize=8
local function offset() return math.floor((boss-1)/pageSize)*pageSize end
local prev=button(-93,204,34,"<",function() choose(raid,offset()-pageSize+1) end)
local nextPage=button(-55,204,34,">",function() choose(raid,offset()+pageSize+1) end)
for i=1,pageSize do
  local n=i
  encounters[i]=button(-225,240+(i-1)*33,206,"",function() choose(raid,offset()+n) end,"list",n)
end
local notesButton=button(-225,507,124,"Personal Notes",function()
  writing=not writing
  refresh()
end)

-- Open upwards so the selector fits even on the last row of the sidebar.
local languages={{"enUS","English"},{"plPL","Polski"},{"deDE","Deutsch"},{"esES","Español"},{"frFR","Français"}}
local menu
local selector=button(-95,507,76,"",function()
  menu:SetShown(not menu:IsShown())
end)
menu=CreateFrame("Frame",nil,selector)
menu:SetSize(206,8+36*#languages)
menu:EnableMouse(true)
menu:Hide()
menu:SetPoint("BOTTOMRIGHT",selector,"TOPRIGHT",0,3)
J.box(menu,0,0,206,8+36*#languages,{.12,.085,.075})
for i,entry in ipairs(languages) do
  local code=entry[1]
  entry.option=J.button(menu,5,5+(i-1)*36,196,entry[2],function()
    addon.setLanguage(code,true)
    refresh()
  end)
end

-- Render the client creature model. The icon remains if model data is unavailable.
local portrait=CreateFrame("PlayerModel",nil,f)
portrait:SetPoint("TOPLEFT",25,-21)
portrait:SetSize(68,68)
-- Keep the icon independent of the hidden model and above the ARTWORK backing.
local fallback=f:CreateTexture(nil,"OVERLAY")
fallback:SetPoint("TOPLEFT",f,"TOPLEFT",29,-25)
fallback:SetSize(60,60)
fallback:SetTexture("Interface/Icons/INV_Misc_MonsterHead_01")
local shownNpc,shownIcon
local function zoom(self)
  if not shownNpc then return end
  if self.SetPortraitZoom then self:SetPortraitZoom(1) end
  fallback:Hide()
end
portrait:SetScript("OnModelLoaded",zoom)
local function setPortrait()
  local tab=full and g.phases[phase]
  local npc=tab and tab.npc or g.npc
  local icon=tab and tab.icon or g.icon
  if icon~=shownIcon then
    shownIcon=icon
    if icon then J.art(fallback,icon)
    else fallback:SetTexture("Interface/Icons/INV_Misc_MonsterHead_01") end
  end
  -- Keep the current animation when only the fallback symbol changes.
  if npc and shownNpc==npc then return end
  shownNpc=nil
  portrait:ClearModel()
  portrait:Hide()
  fallback:Show()
  if npc and portrait.SetCreature then
    shownNpc=npc
    portrait:Show()
    local ok,loaded=pcall(portrait.SetCreature,portrait,npc)
    if not ok or loaded==false then
      shownNpc=nil
      portrait:Hide()
      fallback:Show()
    end
  end
end
local heading=J.text(f,112,21,420,12,{.97,.78,.47})
local title=J.text(f,112,39,438,23)
local mode=J.text(f,112,72,360,13)
local foot=J.text(f,18,515,226,12)
local map
local scroll=CreateFrame("ScrollFrame",nil,f,"UIPanelScrollFrameTemplate")
scroll:SetPoint("TOPLEFT",44,-198)
scroll:SetSize(530,267)
scroll:Hide()
local editor=CreateFrame("EditBox",nil,scroll)
editor:SetSize(526,267)
editor:SetMultiLine(true)
editor:SetAutoFocus(false)
editor:SetFontObject(GameFontHighlight)
editor:SetFont("Interface/AddOns/RaidWise/Media/PTSerif.ttf",15,"")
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
-- Scope and presentation are independent. Changing scope keeps the current view.
local hints=button(12,430,92,"Hints",function()
  full,phase=false,1
  refresh()
end)
local tactic=button(110,430,184,"",function()
  full,phase=true,1
  refresh()
end,"primary")
local textView=button(370,430,100,"Text",function()
  viewingMap=false
  refresh()
end)
local mapView=button(476,430,162,"",function()
  viewingMap=true
  refresh()
end)
local done=button(448,430,190,"Done",function()
  writing=false
  refresh()
end,"primary")
local controls={hints,tactic,textView,mapView}
refresh=function()
  setPortrait()
  addon.write(heading,(g.raid:gsub("PLAYERS$",L("PLAYERS"))))
  addon.write(hints,L("Hints"))
  addon.write(textView,L("Text"))
  addon.write(done,L("Done"))
  title:SetText(g.title)
  for i,b in ipairs(raids) do b:Select(i==raid) end
  local start=offset()
  local bosses=addon.raids[raid].bosses
  prev:SetShown(start>0)
  nextPage:SetShown(start+pageSize<#bosses)
  for i,b in ipairs(encounters) do
    local entry=bosses[start+i]
    b:SetShown(entry~=nil)
    if entry then
      b:SetText(entry.short or entry.title)
      b:SetNumber(start+i)
      b:Select(start+i==boss)
    end
  end
  addon.write(notesButton,L(writing and "Back to Guide" or "Personal Notes"))
  local data=full and g.phases or g.roles
  local index=full and phase or role
  for i,b in ipairs(tabs) do
    if not writing and data[i] and #data>1 then
      b:Show()
      addon.write(b,L(full and data[i].name or data[i][1]))
      b:Select(i==index)
    else b:Hide() end
  end
  local rows={}
  local function add(pair)
    rows[#rows+1]=pair
  end
  if writing then
    addon.write(mode,L("Personal Notes"))
    add({"Private to this character","Type below. Your notes are saved automatically."})
  elseif full then
    addon.write(mode,g.preview and L("Mechanics Preview / Unverified") or L("Full tactic / ")..L(data[phase].range))
    for _,pair in ipairs(data[phase].rows) do add(pair) end
  else
    addon.write(mode,L("Pre-pull hints"))
    for _,pair in ipairs(g.hints) do add(pair) end
    add(g.roles[role])
  end
  local compact=writing or #data==1
  local showMap=viewingMap and not writing
  local y=layout(raid,rows,compact,not full and not writing,showMap)
  local openingNotes=writing and not scroll:IsShown()
  scroll:SetShown(writing)
  if openingNotes then
    editor:SetText(RaidWiseNotes[g.title] or "")
    editor:SetCursorPosition(0)
    scroll:SetVerticalScroll(0)
    editor:SetFocus()
  elseif not writing then editor:ClearFocus() end
  if showMap then
    map=map or addon.CreateMap(f)
    map:Draw(full and phase or 1,not full and role,g)
  elseif map then map:Hide() end
  anchor(notesButton,-225,y)
  anchor(selector,-95,y)
  menu:Hide()
  selector:SetText(addon.language():sub(1,2):upper().."  ^")
  for _,entry in ipairs(languages) do
    entry.option:Select(entry[1]==addon.language())
  end
  foot:SetShown(writing)
  done:SetShown(writing)
  for _,control in ipairs(controls) do control:SetShown(not writing) end
  if writing then
    anchor(foot,18,y+9)
    addon.write(foot,L("Up to 3000 characters."))
    anchor(done,448,y)
  else
    anchor(hints,12,y)
    anchor(tactic,110,y)
    anchor(textView,370,y)
    anchor(mapView,476,y)
    addon.write(tactic,L(g.preview and "Mechanics Preview" or "Full Tactic"))
    addon.write(mapView,L(not full and "Starting Map" or g.preview and "Mechanic Map" or "Phase Map"))
    hints:Select(not full)
    tactic:Select(full)
    textView:Select(not viewingMap)
    mapView:Select(viewingMap)
  end
  root:SetSize(894,y+48)
  local scale=math.min(1,UIParent:GetWidth()/918,UIParent:GetHeight()/(y+80))
  root:SetScale(scale)
  J.updateBorders(scale)
end
root:SetScript("OnHide",function() editor:ClearFocus(); shownNpc=nil; reset() end)
local current
local function detect()
  local name,kind,_,_,_,_,_,id=GetInstanceInfo()
  local r
  if kind=="raid" then
    if id==249 or name=="Onyxia's Lair" then r=1
    elseif name=="Barrow Deeps" or name=="The Barrow Deeps" then r=2
    elseif name=="Hyjal Summit" or name=="The Hyjal Summit" then r=3 end
  end
  if r and r~=current then choose(r,1) end
  current=r
end
local function toggleJournal()
  if root:IsShown() then root:Hide() return end
  detect()
  reset()
  root:Show()
  refresh()
end

for _,event in ipairs({"ADDON_LOADED","PLAYER_ENTERING_WORLD","ZONE_CHANGED_NEW_AREA","PLAYER_REGEN_DISABLED","UI_SCALE_CHANGED","DISPLAY_SIZE_CHANGED"}) do
  root:RegisterEvent(event)
end
root:SetScript("OnEvent",function(_,event,name)
  if event=="ADDON_LOADED" then
    if name=="RaidWise" then
      RaidWiseNotes=RaidWiseNotes or {}
      addon.setLanguage(RaidWiseLanguage or (GetLocale and GetLocale()))
      addon.CreateMinimapButton(toggleJournal)
    end
  elseif event=="PLAYER_REGEN_DISABLED" then root:Hide()
  elseif event=="UI_SCALE_CHANGED" or event=="DISPLAY_SIZE_CHANGED" then
    if root:IsShown() then refresh() end
  else detect() end
end)
SLASH_RAIDWISE1="/raidwise"
SlashCmdList.RAIDWISE=toggleJournal
