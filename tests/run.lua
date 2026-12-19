assert(_VERSION=="Lua 5.1","Run with Lua 5.1")
local create=dofile("tests/mocks.lua")
for _,name in ipairs({"navigation","minimap","views","borders","positioning","map_cache","media","chillhowl","amethrax","elder","khalith","well","pair","songwood","sonya","hyjal","notes","localization","detection","combat"}) do
  local test=dofile("tests/test_"..name..".lua")
  test(create(),create)
  print("PASS  "..name)
end
