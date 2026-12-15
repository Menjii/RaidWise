local _, a = ...
local ony=a.guide
ony.npc,ony.hasMap=10184,true
local bosses={}
a.raids={{name="Onyxia's Lair", bosses={ony}}, {name="Barrow Deeps", bosses=bosses}}
local function boss(name,short,id,hint,position,roles,rows,preview)
  local g={title=name,short=short,npc=id,raid="BARROW DEEPS   /   10 PLAYERS",
    hints={{"Before the pull",hint},{"Positioning",position}},roles={},preview=preview,
    phases={{name="Encounter",range=preview and "Preview" or "Fight plan",rows=rows}}}
  for i,r in ipairs(ony.roles) do g.roles[i]={r[1],roles[i]} end
  bosses[#bosses+1]=g
end

bosses[1]=a.chillhowl

bosses[2]=a.amethrax

bosses[3]=a.elder
bosses[4]=a.khalith
bosses[5]=a.well
bosses[6]=a.pair

bosses[7]=a.songwood

boss("Sonya Darkhallow","Sonya Darkhallow",259912,
  "Plan healing coverage for sustained damage and agree on a direction to move.",
  "Keep a clear stretch of floor available for the group to relocate.",
  {"Move toward open ground as space shrinks.","Stagger cooldowns across sustained damage.","Keep an exit clear near the boss.","Leave gaps for players moving out."},
  {{"Fan of Knives","Prepare for several seconds of physical damage followed by periodic damage. Keep healing after the channel ends."},
   {"Enveloping Shadows","Expect continuous shadow damage while Sonya is hidden. Move away from the location targeted by her ambush and avoid crossing another player."},
   {"Shadow Barrage","Move away from the shadow pool left by the knives. Use adjacent open space to avoid cutting the room in half."}},true)
