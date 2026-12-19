return function(ui,create)
  local click=ui.click
  assert(not ui.find("EN").enabled)
  click("Ranged")
  click("Starting Map")
  click("PL")
  assert(ui.savedLanguage()=="plPL" and not ui.find("Na dystans").enabled)
  assert(ui.find("WEJŚCIE","Label") and ui.find("Zasięg ogona","Label"))
  assert(ui.find("Stań dalej","Label") and ui.find("40 GRACZY","Label"))
  click("Pełna taktyka")
  click("2 - Lot")
  assert(ui.find("Unik w bok","Label") and not ui.find("Zasięg ogona","Label"))
  click("EN")
  assert(ui.find("Dodge sideways","Label") and not ui.find("2 - Air").enabled)
  click("PL")
  click("Tekst")
  assert(ui.find("Wyobraź sobie","Label"))
  click("3 - Lądowanie")
  assert(ui.find("Po każdym","Label"))
  click("Moje notatki")
  local note="Zażółć gęślą jaźń"
  ui.typeNote(note)
  click("EN")
  assert(ui.editor.text==note and ui.notes.Onyxia==note)
  local reload=create(ui.notes,nil,"plPL",ui.savedLanguage())
  assert(reload.find("Personal Notes"))
  local pl=create(nil,nil,"plPL")
  assert(pl.find("Moje notatki") and not pl.savedLanguage())
  assert(pl.addon.L("Unknown")== "Unknown")
  assert(create(nil,nil,"deDE").find("Personal Notes"))
  pl.click("Barrow Deeps")
  assert(pl.find("Chillhowl") and pl.find("Ustawienie"))
  local translations=pl.addon.locales.plPL
  pl.click("Khalith")
  assert(pl.find(translations[pl.addon.khalith.hints[1][2]],"Label").font:find("PTSerif.ttf",1,true))
  assert(pl.find("Khalith the Dreadspinner","Label").font=="GameFont.ttf")
  assert(pl.find("Uzdrowiciel").raidWiseLabel.font=="GameFont.ttf")
  pl.click("Ustawienie")
  assert(pl.find(translations[pl.addon.khalith.roles[1][2]],"Label"))
  pl.click("Pełna taktyka")
  pl.click("2 - Fixate")
  assert(pl.find(translations[pl.addon.khalith.mapText[2][3]],"Label") and pl.find("Trasa ucieczki","Label"))
  pl.click("EN")
  assert(pl.find("Circle Arrax","Label") and pl.find("Kite route","Label"))

  local function check(source)
    assert(translations[source] and translations[source]~="",source)
    if #source>50 then assert(translations[source]~=source,source) end
  end
  for _,raid in ipairs(pl.addon.raids) do
    for _,g in ipairs(raid.bosses) do
      for _,row in ipairs(g.hints) do check(row[1]); check(row[2]) end
      for _,row in ipairs(g.roles) do check(row[1]); check(row[2]) end
      for _,phase in ipairs(g.phases) do
        check(phase.name)
        if g.mapText then check(phase.range) end
        for _,row in ipairs(phase.rows) do
          if g.mapText then check(row[1]) end
          check(row[2])
        end
      end
      for _,row in ipairs(g.mapText or {}) do check(row[1]); check(row[3]) end
      for _,legend in ipairs(g.mapLegend) do
        for _,entry in ipairs(legend) do check(entry[2]) end
      end
    end
  end
end
