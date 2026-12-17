local _, addon = ...
local groundLegend={
  {"Drake","Onyxia"},{"OnyFront","Frontal cone"},{"OnyTail","Tail sweep"}
}
addon.guide = {
  mapLegend={
    groundLegend,
    {{"OnyLane","Deep Breath"},{"OnyDodge","Dodge sideways"},{"Guard","Lair Guard"}},
    groundLegend
  },
  title="Onyxia", raid="ONYXIA'S LAIR   /   40 PLAYERS",
  hints={
    {"Before you enter", "Bring your Drakefire Amulet and prepare fire protection. Ask which side of the room your group will use."},
    {"On the pull", "Let the tank position Onyxia first. Unless you're tanking, start at her flank and leave yourself room to move."},
    {"What to watch", "Keep an eye on where she faces. Give other players space and stay away from the eggs along the walls."}
  },
  roles={
    {"Tank", "Decide who will position Onyxia and who will cover the entrance."},
    {"Healer", "Agree on tank assignments. Check that you can reach your targets from your side of the room."},
    {"Melee", "Wait for Onyxia to settle, then approach from the side. Never cross behind her tail."},
    {"Ranged", "Choose a spot with a clear view of the room. Leave space between you and the next player."}
  },
  phases={
    {name="1 - Ground", range="100-65%", rows={
      {"The pull", "The main tank runs up the middle and faces Onyxia toward the far wall. Everyone else enters along the sides. Hold damage until she stops turning."},
      {"Flame Breath and Cleave", "Only the main tank stands in front, with their back to the wall. Healers keep the tank topped up. Both DPS groups attack from the flanks."},
      {"Tail Sweep", "A hit from the tail can knock you into the eggs and spawn whelps. If Onyxia turns, move with her flank."},
      {"Before takeoff", "Assign two tanks to the guards at the entrance. Decide who will gather the whelps and who will heal each group."}}},
    {name="2 - Air", range="65-40%", rows={
      {"Fireball", "Spread about 8 yards apart to limit splash damage. Ranged DPS keep attacking Onyxia while the ground team has control."},
      {"Deep Breath", "Trace a line through her tail and head. Move sideways out of that lane, then spread out again after she passes."},
      {"Two Onyxian Lair Guards", "Each off-tank picks up one guard at the entrance. Separate them and face them away from the raid. When Blast Nova starts, everyone nearby moves out, including tanks."},
      {"Whelps", "Gather the whelps before using area damage. If guards are still alive at about 42%, slow damage on Onyxia and clear the room before she lands."}}},
    {name="3 - Landing", range="40-0%", rows={
      {"Landing", "Let the main tank regain control and face Onyxia toward the wall. Stop attacking if she turns toward the group. Return to her flanks once she settles."},
      {"Bellowing Roar", "Coordinate fear protection for the main tank, such as Fear Ward and Berserker Rage. A backup tank should be ready to take over."},
      {"Lava", "After each fear, check your feet. Move off the cracks and return to the flank. Healers check the tank first, then injured players in their group."},
      {"Finish", "Keep avoiding her breath, cleave and tail until the fight ends. If the tank moves, reposition before resuming damage."}}}
  }
}
