local _,a=...
local ony=a.guide
ony.npc,ony.hasMap=10184,true
a.raids={
  {name="Onyxia's Lair",bosses={ony}},
  {name="Barrow Deeps",bosses={
    a.chillhowl,a.amethrax,a.elder,a.khalith,a.well,a.pair,a.songwood,a.sonya,a.umbrinoth
  }},
  {name="Hyjal Summit",bosses=a.hyjal}
}
