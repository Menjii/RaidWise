local _,addon=...
local J={}
addon.journal=J
local gold={.94,.76,.44}
local ivory={.96,.89,.73}
local bronze={.53,.37,.19}
local ink={.20,.12,.07}
local oxblood={.43,.13,.06}
local dark={.12,.085,.075}
local function color(t,c) t:SetColorTexture(c[1],c[2],c[3],c[4] or 1) end
function J.box(parent,x,y,w,h,c,layer,level)
  local t=parent:CreateTexture(nil,layer or "BACKGROUND",nil,level or 1)
  t:SetPoint("TOPLEFT",x,-y)
  t:SetSize(w,h)
  color(t,c)
  return t
end
function J.art(t,name)
  t:SetTexture("Interface/AddOns/RaidWise/Media/"..name..".tga")
end
function J.text(parent,x,y,w,size,c,align)
  local l=parent:CreateFontString(nil,"OVERLAY","GameFontHighlight")
  l:SetPoint("TOPLEFT",x,-y)
  l:SetWidth(w)
  l:SetJustifyH(align or "LEFT")
  addon.journalFont(l,size)
  l:SetShadowOffset(0,0)
  l:SetTextColor(unpack(c or ivory))
  return l
end

-- Keep opposite edges one physical pixel apart from the fill, even at fractional UI scales.
local fills={}
local lastInset
function J.updateBorders(scale)
  local height
  if GetPhysicalScreenSize then
    local _,pixels=GetPhysicalScreenSize()
    height=pixels
  end
  local inset
  if height and height>0 then
    inset=UIParent:GetHeight()/height/scale
  else
    inset=1/(UIParent:GetEffectiveScale()*scale)
  end
  if inset==lastInset then return end
  lastInset=inset
  for _,fill in ipairs(fills) do
    fill:ClearAllPoints()
    fill:SetPoint("TOPLEFT",inset,-inset)
    fill:SetPoint("BOTTOMRIGHT",-inset,inset)
  end
end

local function bordered(parent,lineColor,fillColor)
  local line=parent:CreateTexture(nil,"BACKGROUND",nil,1)
  line:SetAllPoints(parent)
  color(line,lineColor)
  local fill=parent:CreateTexture(nil,"BACKGROUND",nil,2)
  color(fill,fillColor)
  fills[#fills+1]=fill
  return line,fill
end

function J.button(parent,x,y,w,caption,action,style,number)
  local b=CreateFrame("Button",nil,parent)
  local list=style=="list"
  local h=list and 32 or 34
  b:SetPoint("TOPLEFT",x,-y)
  b:SetSize(w,h)
  local line,fill=bordered(b,bronze,dark)
  local bar=J.box(b,0,0,3,h,gold,"ARTWORK")
  local l=J.text(b,0,0,w-(list and 42 or 8),list and 13 or 14,ivory)
  b:SetFontString(l)
  b.raidWiseLabel=l
  l:ClearAllPoints()
  if list then
    l:SetPoint("LEFT",35,0)
    local index=J.text(b,9,9,24,12,gold)
    function b:SetNumber(n) index:SetText(string.format("%02d",n)) end
    b:SetNumber(number)
  else
    l:SetPoint("CENTER")
    l:SetJustifyH("CENTER")
  end
  local selected=false
  local function paint(hover)
    local primary=style=="primary"
    local bright=hover or selected
    color(line,bright and gold or list and {0,0,0,0} or bronze)
    color(fill,selected and {.37,.22,.11} or primary and (hover and {.63,.21,.11} or {.45,.12,.075})
      or hover and {.28,.19,.12} or list and {0,0,0,0} or dark)
    bar:SetShown(selected)
    l:SetTextColor(unpack(bright and {1,.88,.57} or ivory))
  end
  function b:Select(value)
    selected=value
    self:SetEnabled(not value)
    paint(false)
  end
  b:SetScript("OnEnter",function() paint(true) end)
  b:SetScript("OnLeave",function() paint(false) end)
  b:SetScript("OnClick",action)
  b:SetText(caption)
  paint(false)
  return b
end

function J.decorate(root,f)
  bordered(root,{.72,.53,.27},{.056,.067,.088})
  local leather=root:CreateTexture(nil,"BACKGROUND",nil,3)
  leather:SetPoint("TOPLEFT",3,-3)
  leather:SetPoint("BOTTOMRIGHT",-3,3)
  J.art(leather,"Leather")
  local seam=J.box(f,0,9,2,1,bronze)
  seam:SetPoint("BOTTOMLEFT",0,9)
  J.text(f,-226,19,208,23,gold,"CENTER"):SetText("RaidWise")
  addon.bindLabel(J.text(f,-226,48,208,11,ivory,"CENTER"),"R A I D   J O U R N A L")
  J.box(f,-221,72,194,1,bronze)
  addon.bindLabel(J.text(f,-217,215,112,12,gold),"ENCOUNTERS")
  local banner=J.box(f,12,10,626,90,dark)
  J.box(f,22,18,74,74,gold,"BORDER")
  J.box(f,24,20,70,70,dark,"ARTWORK")
  local page=J.box(f,12,150,626,350,dark)
  local sections={}
  for i=1,4 do
    local h=J.text(f,44,0,558,16,oxblood)
    local p=J.text(f,44,0,558,15,ink)
    p:SetSpacing(3)
    sections[i]={h,p}
  end
  local rule=J.box(f,44,355,552,1,{.40,.24,.10,.46},"BORDER")
  return function(raid,rows,compact,hints,map)
    J.art(banner,raid==1 and "Lair" or raid==3 and "SummitSky" or "Deeps")
    local top=compact and 108 or 150
    local y=top+22
    rule:SetShown(hints and not map)
    for i,parts in ipairs(sections) do
      if hints and i==#rows and not map then
        y=math.max(y+16,375)
        rule:ClearAllPoints()
        rule:SetPoint("TOPLEFT",44,-y+15)
      end
      for j,l in ipairs(parts) do
        local row=rows[i]
        l:SetShown(row~=nil and not map)
        if row and not map then
          l:ClearAllPoints()
          l:SetPoint("TOPLEFT",44,-y)
          addon.write(l,addon.L(row[j]))
          y=y+math.ceil(l:GetStringHeight())+(j==1 and 6 or 17)
        end
      end
    end
    local bottom=map and 542 or math.max(495,y+8)
    page:ClearAllPoints()
    page:SetPoint("TOPLEFT",12,-top)
    page:SetSize(626,bottom-top)
    if map then color(page,{.06,.07,.085}) else J.art(page,"Page") end
    return bottom+12
  end
end
