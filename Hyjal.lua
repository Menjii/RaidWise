local _,addon=...
local guides={}
addon.hyjal=guides

-- Coordinates describe a schematic arena, not world positions.
local function add(title,short,plan,tank,heal,melee,ranged,ability,key,response,layout,targets)
  local g={
    title=title,short=short,icon="Peak"..(#guides+1),preview=true,hasMap=true,
    raid="HYJAL SUMMIT   /   20 PLAYERS",hintKey="Example assignment",
    hints={{"Before the pull",plan},{"Positioning","Check the starting map with your group. Agree on a safe route before moving."}},
    roles={{"Tank",tank},{"Healer",heal},{"Melee",melee},{"Ranged",ranged}},
    phases={
      {name="Setup",range="Setup",rows={{"Raid plan",plan},{"Tanks",tank},{"Healing",heal}}},
      {name=ability,range=ability,rows={{ability,response},{"Melee",melee},{"Ranged",ranged}}}
    },
    mapText={{"Starting positions","Gold / Encounter",plan},{ability,key,response}}
  }
  guides[#guides+1]=g
  function g.drawings(art,caption,pin,layers)
    for step,f in ipairs(layers) do
      art(f,"Summit",188,188,376,"BACKGROUND")
      local function player(role,x,y)
        pin(f,role,x,y,21)
      end
      local function enemy(x,y)
        art(f,g.icon,x,y,38)
      end
      local function mark(x,y)
        art(f,"PowerPulse",x,y,54,"BORDER")
      end
      if layout=="council" then
        for i,p in ipairs({{100,90},{276,90},{100,260},{276,260}}) do
          local x,y=unpack(p)
          enemy(x,y)
          if step==2 and i==1 then mark(x,y) end
          player(1,x,y-35)
          player(3,x,y+34)
          player(2,x+45,y)
          player(4,x-43,y)
          player(4,x-43,y+37)
          caption(f,x-56,y+51,112,({"Mave","Baelin","Starsong","Sendariel"})[i])
        end
      elseif layout=="split" then
        for _,x in ipairs({96,280}) do
          enemy(x,113)
          player(1,x,73)
          for dx=-36,36,36 do player(3,x+dx,155) end
          for dx=-27,27,54 do player(2,x+dx,207) end
          for dx=-54,54,36 do player(4,x+dx,267) end
        end
        if step==2 then mark(188,214) end
        caption(f,143,169,90,"Ala'ro")
      else
        local shift=layout=="flank" and -86 or 0
        enemy(188+shift,109)
        local slots={{188+shift,65},{244+shift,97}}
        for i=1,6 do
          local x=layout=="flank" and 148+(i-1)%3*33 or 138+(i-1)%3*50
          slots[i+2]={x,146+math.floor((i-1)/3)*33}
        end
        for i=1,12 do
          local gap=layout=="stack" and 32 or 69
          local x=188+((i-1)%4-1.5)*gap
          if layout=="flank" then x=259+((i-1)%4-1.5)*43 end
          slots[i+8]={x,215+math.floor((i-1)/4)*(layout=="stack" and 32 or 48)}
        end
        if step==2 then
          for _,p in ipairs(targets) do
            local index,x,y=unpack(p)
            if index>0 then slots[index]={x,y} end
            mark(x,y)
          end
        end
        for i,p in ipairs(slots) do
          player(i<=2 and 1 or i<=8 and 3 or i<=12 and 2 or 4,p[1],p[2])
        end
      end
    end
  end
end

add("Bandalar, Summit Guardian","Bandalar",
  "Face the boss away. Leave open ground on both sides for marked players.",
  "Point Wild Slash away. Have the spare tank gather the Treants before cleave starts.",
  "Spread ten yards apart and dispel Roots quickly.",
  "Stay behind Bandalar. Reserve a clear route out of melee.",
  "Leave ten yards between players. Wait for the tank to secure the Treants.",
  "Heaven's Wrath","Red / Marked melee",
  "The marked player has five seconds to get more than ten yards from allies. Let them leave alone.",nil,{{3,57,102}})

add("Time-Lost Battalion","Time-Lost Battalion",
  "Keep a lane open for reinforcements. Agree which tank takes the next boss.",
  "Gather adds near the active boss. The spare tank takes the next boss.",
  "Assign dispels for all four Fel Kindling targets.",
  "Cleave adds once the tank has control. Dodge Boulder Toss.",
  "Focus adds and leave ten yards between players for Chaotic Attack.",
  "Fel Kindling","Red / Dispel targets",
  "Split four dispels between healers. These targets are examples. Check actual debuffs before casting.",nil,
  {{13,65,257},{16,311,257},{18,143,312},{19,233,312}})

add("Old Gloomlurker",nil,
  "Start in the middle. Assign two healers to the tanks and two to the search team.",
  "Swap after each Mournful Blow. Keep the boss away from the Horror.",
  "Stay with your assigned group. Prepare for raid damage from Wail.",
  "Join the search team and switch to the Horror when it appears.",
  "Call the Horror's location and focus it immediately.",
  "Beseech the Mists","Red / Example Horror",
  "Find and kill the Mist-Forgotten Horror. Keep it away from the boss to prevent healing from Renewing Fog.",nil,{{0,188,345}})

add("Kathris the Haunted","Kathris",
  "Set an interrupt order for Shriek. Pick a distant spot to gather ghosts.",
  "Swap on Shrouding Bolt. Call the next interrupt.",
  "Keep departing targets in range and cover the tank swap.",
  "Interrupt Shriek. Watch for fear near the boss during Soul Tether.",
  "Stun and kill ghosts together before returning to the boss.",
  "Soul Rip","Red / Example runners",
  "Run far from the raid in the same direction. Leave a gap between runners and drop ghosts close enough to stun together.",nil,
  {{13,51,83},{14,65,142}})

add("Elder Minderel",nil,
  "Split between Sylandris and Aelandra. Assign healers to restore Ala'ro.",
  "Separate the Huntresses. Swap on Faerie Fire in the second phase.",
  "Heal Ala'ro to full to break immunity. Keep both tanks covered.",
  "Watch for Lunar Rage at half health and be ready to switch.",
  "Cover both sides. Kill Druids of the Talon draining Ala'ro.",
  "Restore Ala'ro","Red / Healing priority",
  "Bring Ala'ro to full health. Stop the drain quickly so healers can finish the job.","split")

add("Council of Thorns",nil,
  "Give each enemy a tank. Assign interrupts on Mave and plan a pillar for Baelin.",
  "Use a pillar for Baelin's roar. Move Starsong out of pools and collect Sendariel's Treants.",
  "Keep Baelin's tank topped for Maul. Dispel Moonfire on Starsong's tank.",
  "Rotate interrupts on Mave. Call for a backup if yours is unavailable.",
  "Cover missed interrupts and help kill Treants once secured.",
  "Tranquility","Red / Interrupt Mave",
  "Stop Mave's Tranquility immediately. Keep the other enemies separated while the interrupt team works.","council")

add("The Wild King",nil,
  "Give the active tank a clear side. Spread out for Chain Lightning.",
  "Swap on Dire Laceration. Leave the active tank alone during Wild Form.",
  "Plan sustained healing for Dreamfall. Move away from spirits.",
  "Leave the active tank plenty of space during Thunder Lizard.",
  "Keep gaps between players. Avoid Assimilation pools and approaching spirits.",
  "Thunder Lizard","Red / Isolated tank",
  "Melee and the spare tank stay more than ten yards from the active tank. Keep the tank in healing range.",nil,
  {{1,188,52},{2,288,142}})

add("Ancient of Decay",nil,
  "Choose an outside drop area and a direction for the raid to move together.",
  "Swap at one or two Rotting Breaths. Prepare for Putrid Strike.",
  "Wait for Mycosis targets to reach the outside before dispelling.",
  "Move with the tank during Putrefaction. Avoid exploding mushrooms.",
  "Leave the drop area clear. Keep away from mushrooms to avoid reinfection.",
  "Mycosis","Red / Outside dispels",
  "Both targets leave the group before a dispel. Avoid the mushrooms left behind and move together for Putrefaction.",nil,
  {{13,55,115},{16,320,115}})

add("Sylvestris Dusksong","Sylvestris",
  "Choose a pillar for the tanks. Spread the raid with room to dodge.",
  "Stand with your back to a pillar. Swap during the Charged Shot cast.",
  "Prepare for the tank change and keep the farthest players in range.",
  "Keep escape lanes clear when Rain of Arrows lands.",
  "Stay at least eleven yards apart for Ricochet. Move out of Rain of Arrows.",
  "Charged Shot","Red / Incoming tank",
  "The spare tank taunts while the shot is casting. Set up at the pillar before the cast starts.",nil,{{2,230,60}})

add("Gharalis the Abyssal","Gharalis",
  "Pull near water. Keep the route into the water clear on one side.",
  "Swap after every Viscous Bite or when the tank gets Miasma.",
  "Keep players in range on the way to the water. Cover the tank swap.",
  "Dodge Rotting Spit. Switch to Kathris when Gharalis dies.",
  "Burn Kathris during her 30-second window. Repeat until she reaches 40%.",
  "Miasma","Red / Water side",
  "Enter the water with Miasma. The left edge represents water here. Check the actual shoreline before pulling.",nil,
  {{13,46,151}})

add("Anara Chillwind",nil,
  "Group behind Anara on the outer ring, right of the bridge. Move together for Starfall.",
  "Swap on Lunar or Umbral Fire. Cross to the opposite side for the dispel.",
  "Wait for marked players to leave before dispelling. Track the outgoing tank.",
  "Stay behind Anara and follow the group through Starfall.",
  "Keep the route to the bridge open. Take Singularity far away.",
  "Lunar Mark","Red / Toward bridge",
  "Move behind the group toward the bridge before the dispel. The bottom of this diagram represents the bridge.","stack",
  {{18,188,338}})

add("Tracker Stillwind","Stillwind",
  "Face the boss away. Assign someone to watch the edge for the wind source.",
  "Swap on Pierce Armor and use mitigation for Burning Blade.",
  "Spot heal Serrated Barb and prepare for Burning Blade damage.",
  "Avoid Freezing Arrow traps. Leave room to run into the wind.",
  "Dodge Multi-Shot and check the edge for the bird as the wind changes.",
  "Howling Wind","Red / Example source",
  "Run toward the bird at the edge. Adjust as the wind shifts. The source can appear on another side.",nil,{{0,48,136}})

add("Nythus the Dreambound","Nythus",
  "Tank on the left. Keep the raid right and assign two ranged players to bait lightning.",
  "Face the breath away. Swap after one or two Breaths of Decay.",
  "Cover both lightning baits and plan heavy healing for Rootbound Agony.",
  "Break your own Crushing Brambles first, then help nearby players.",
  "Two assigned players bait in the middle. Everyone else stays right.",
  "Emerald Lightning","Red / Ranged baits",
  "Keep the two bait players apart in the middle. Healers cover both while the rest stay out of their lanes.","flank",
  {{13,144,253},{17,144,315}})
