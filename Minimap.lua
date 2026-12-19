local _,addon=...

function addon.CreateMinimapButton(toggle)
  if not Minimap then return end
  local button=CreateFrame("Button","RaidWiseMinimapButton",Minimap)
  button:SetSize(28,28)
  button:SetFrameStrata("MEDIUM")
  button:SetFrameLevel(Minimap:GetFrameLevel()+8)
  button:RegisterForClicks("LeftButtonUp")
  button:RegisterForDrag("LeftButton")
  local icon=button:CreateTexture(nil,"ARTWORK")
  icon:SetAllPoints()
  addon.journal.art(icon,"MinimapOwl")
  icon:SetVertexColor(.93,.88,.82)

  local function position()
    local angle=tonumber(RaidWiseMinimapAngle) or math.rad(225)
    button:ClearAllPoints()
    button:SetPoint("CENTER",Minimap,"CENTER",
      (Minimap:GetWidth()/2+5)*math.cos(angle),
      (Minimap:GetHeight()/2+5)*math.sin(angle))
  end
  local function drag()
    local cx,cy=Minimap:GetCenter()
    if not cx or not cy then return end
    local x,y=GetCursorPosition()
    local scale=Minimap:GetEffectiveScale()
    local dx,dy=x/scale-cx,y/scale-cy
    if dx*dx+dy*dy<1 then return end
    RaidWiseMinimapAngle=math.atan2(dy,dx)
    position()
  end
  local function stop()
    button:SetScript("OnUpdate",nil)
  end
  button:SetScript("OnDragStart",function(self)
    GameTooltip:Hide()
    self:SetScript("OnUpdate",drag)
  end)
  button:SetScript("OnDragStop",stop)
  button:SetScript("OnHide",stop)
  button:SetScript("OnClick",toggle)
  button:SetScript("OnEnter",function(self)
    icon:SetVertexColor(1,1,1)
    GameTooltip:SetOwner(self,"ANCHOR_LEFT")
    GameTooltip:SetText("RaidWise")
    GameTooltip:AddLine(addon.L("Click to toggle the journal, even in combat."),1,1,1)
    GameTooltip:AddLine(addon.L("Drag to move around the minimap."),1,1,1)
    GameTooltip:Show()
  end)
  button:SetScript("OnLeave",function()
    icon:SetVertexColor(.93,.88,.82)
    GameTooltip:Hide()
  end)
  button:RegisterEvent("PLAYER_ENTERING_WORLD")
  button:SetScript("OnEvent",position)
  Minimap:HookScript("OnSizeChanged",position)
  position()
end
