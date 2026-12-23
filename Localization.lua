local _,addon=...
-- English source strings double as fallback keys. Never translate saved data.
addon.locales={enUS={}}
local active="enUS"
local fonts,labels={},{}
local serif="Interface/AddOns/RaidWise/Media/PTSerif.ttf"

function addon.L(source)
  return addon.locales[active][source] or source
end

-- Keep WoW's typeface for labels it can render. The client font lacks
-- Polish glyphs, so only strings using those characters need PT Serif.
function addon.journalFont(widget,size)
  fonts[widget]=size
  widget:SetFont(STANDARD_TEXT_FONT,size,"")
end

function addon.write(widget,text)
  local label=widget.raidWiseLabel or widget
  local size=fonts[label]
  if size then
    local needsPolish=active=="plPL" and text:find("[\196\197\195][\128-\191]")
    label:SetFont(needsPolish and serif or STANDARD_TEXT_FONT,size,"")
  end
  widget:SetText(text)
end

-- Map frames are cached. Refresh their captions without rebuilding any frames.
function addon.bindLabel(widget,source)
  labels[widget]=source
  addon.write(widget,addon.L(source))
end

function addon.language() return active end

function addon.setLanguage(code,save)
  if code=="esMX" then code="esES" end
  if not addon.locales[code] then code="enUS" end
  if save then RaidWiseLanguage=code end
  if active==code then return end
  active=code
  for widget,source in pairs(labels) do addon.write(widget,addon.L(source)) end
end
