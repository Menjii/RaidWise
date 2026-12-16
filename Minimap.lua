local _,addon=...

function addon.CreateMinimapButton(toggle)
  if not Minimap then return end
  local button=CreateFrame("Button","RaidWiseMinimapButton",Minimap)
  button:SetSize(30,30)
  button:SetFrameStrata("MEDIUM")
  button:SetFrameLevel(Minimap:GetFrameLevel()+8)
  button:RegisterForClicks("LeftButtonUp")
  button:RegisterForDrag("LeftButton")
  local border=button:CreateTexture(nil,"BACKGROUND")
  border:SetAllPoints()
  border:SetColorTexture(.82,.59,.28)
  local icon=button:CreateTexture(nil,"ARTWORK")
  icon:SetPoint("TOPLEFT",2,-2)
  icon:SetPoint("BOTTOMRIGHT",-2,2)
  addon.journal.art(icon,"RaidWise")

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
    border:SetColorTexture(1,.86,.46)
    GameTooltip:SetOwner(self,"ANCHOR_LEFT")
    GameTooltip:SetText("RaidWise")
    GameTooltip:AddLine("Click to toggle the journal outside combat.",1,1,1)
    GameTooltip:AddLine("Drag to move around the minimap.",1,1,1)
    GameTooltip:Show()
  end)
  button:SetScript("OnLeave",function()
    border:SetColorTexture(.82,.59,.28)
    GameTooltip:Hide()
  end)
  button:RegisterEvent("PLAYER_ENTERING_WORLD")
  button:SetScript("OnEvent",position)
  Minimap:HookScript("OnSizeChanged",position)
  position()
end
