-- Minimal WoW UI simulation. Only explicitly listed visual operations are ignored.
return function(savedNotes,savedAngle,locale,savedLanguage)
  local ui = {objects = {}, combat = false, addon = {}}
  local env = setmetatable({
    RaidWiseMinimapAngle=savedAngle,
    STANDARD_TEXT_FONT="GameFont.ttf",
    RaidWiseLanguage=savedLanguage, GetLocale=function() return locale or "enUS" end,
    GetCursorPosition=function() return ui.mouseX,ui.mouseY end,
    UISpecialFrames = {}, SlashCmdList = {}, RaidWiseNotes = savedNotes,
    InCombatLockdown = function() return ui.combat end,
    GetInstanceInfo = function() return ui.zone, ui.kind, nil,nil,nil,nil,nil,ui.id end
  }, {__index = _G})
  env._G = env
  local m = {}
  for name in string.gmatch([[
    RegisterForClicks SetFrameLevel SetOwner AddLine
    ClearAllPoints ClearFocus ClearModel EnableMouse RegisterForDrag SetAllPoints
    SetAutoFocus SetBackdrop SetBackdropBorderColor SetBackdropColor SetClampedToScreen
    SetColorTexture SetTexCoord SetVertexColor SetCursorPosition SetFocus SetFontObject SetFrameStrata SetJustifyH
    SetMaxLetters SetMovable SetMultiLine SetPoint SetPortraitZoom SetScale SetScrollChild
    SetSize SetSpacing SetWidth SetFont SetTextColor SetShadowOffset SetFontString StartMoving StopMovingOrSizing
  ]], "%w+") do m[name] = function() end end

  function env.GetPhysicalScreenSize() return 1280,ui.pixels or 720 end
  function m:SetCursorPosition(pos) self.cursor=pos end
  function m:SetScale(scale) self.scale=scale end
  function m:ClearAllPoints() self.points={} end
  function m:SetPoint(key,x,y,...)
    self.points=self.points or {}
    self.points[key]={x,y,...}
  end
  function env.CreateFrame(kind, name, parent)
    local obj = setmetatable({
      kind=kind, parent=parent, shown=true, enabled=true, text="", scripts={}, events={}
    }, {__index=m})
    ui.objects[#ui.objects+1] = obj
    if name then env[name] = obj end
    if kind == "EditBox" then ui.editor = obj end
    if kind == "PlayerModel" then ui.model = obj end
    return obj
  end
  function m:CreateFontString() return env.CreateFrame("Label",nil,self) end
  function m:CreateTexture(_,layer,_,level)
    local t=env.CreateFrame("Texture",nil,self)
    t.layer,t.level=layer,level
    return t
  end
  function m:SetFont(path,size) self.font=path end
  function m:SetTexture(path) self.path=path end
  function m:GetWidth() return 1280 end
  function m:GetHeight() return ui.height or 720 end
  function m:GetStringHeight() return #self.text/5 end
  function m:GetVerticalScroll() return self.offset or 0 end
  function m:SetVerticalScroll(v) self.offset=v end
  function m:GetText() return self.text end
  function m:SetText(s)
    self.text=s
    if self.scripts.OnTextChanged then self.scripts.OnTextChanged(self,false) end
  end
  function m:SetScript(k,v) self.scripts[k]=v end
  function m:RegisterEvent(k) self.events[k]=true end
  function m:SetEnabled(v) self.enabled=v end
  function m:IsShown() return self.shown end
  function m:visible() return self.shown and (not self.parent or self.parent:visible()) end
  function m:Show() self.shown=true end
  function m:Hide()
    local was=self.shown
    self.shown=false
    if was and self.scripts.OnHide then self.scripts.OnHide(self) end
  end
  function m:SetShown(v) if v then self:Show() else self:Hide() end end
  function m:SetCreature(id)
    self.npc=id
    self.scripts.OnModelLoaded(self)
  end
  env.UIParent=env.CreateFrame("Frame")
  env.Minimap=env.CreateFrame("Frame",nil,env.UIParent)
  function env.Minimap:GetFrameLevel() return 3 end
  function env.Minimap:GetCenter() return 100,100 end
  function env.Minimap:GetEffectiveScale() return 0.8 end
  function env.Minimap:GetWidth() return 140 end
  function env.Minimap:GetHeight() return 140 end
  function env.Minimap:HookScript(k,v) self.scripts[k]=v end
  env.GameTooltip=env.CreateFrame("Tooltip",nil,env.UIParent)
  for line in io.lines("RaidWise.toc") do
    local path=line:match("^%s*([^#]+%.lua)%s*$")
    if path then setfenv(assert(loadfile(path)),env)("RaidWise",ui.addon) end
  end
  ui.root=assert(env.RaidWiseGuideFrame)
  function ui.event(event,...)
    assert(ui.root.events[event], "Event not registered: "..event)
    ui.root.scripts.OnEvent(ui.root,event,...)
  end
  function ui.open() env.SlashCmdList.RAIDWISE() end
  function ui.find(s,kind)
    for _,obj in ipairs(ui.objects) do
      if obj.kind==(kind or "Button") and obj:visible() and obj.text:find(s,1,true)
        and (kind=="Label" or obj.text==s) then return obj end
    end
  end
  function ui.click(s)
    local button=assert(ui.find(s),"Missing visible button: "..s)
    assert(button.enabled,"Disabled button: "..s)
    button.scripts.OnClick(button)
  end
  function ui.typeNote(text)
    assert(ui.editor:visible())
    ui.editor.text=text
    ui.editor.scripts.OnTextChanged(ui.editor,true)
  end
  ui.event("ADDON_LOADED","RaidWise")
  ui.minimap=env.RaidWiseMinimapButton
  function ui.savedLanguage() return env.RaidWiseLanguage end
  function ui.savedAngle() return env.RaidWiseMinimapAngle end
  ui.notes=env.RaidWiseNotes
  ui.open()
  return ui
end
