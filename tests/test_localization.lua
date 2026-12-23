return function(ui,create)
  local click=ui.click
  local function switch(client,name)
    client.click(client.addon.language():sub(1,2):upper().."  ^")
    client.click(name)
    assert(not client.find("Deutsch"))
  end
  assert(ui.find("EN  ^") and not ui.find("Deutsch"))
  click("Ranged")
  click("Starting Map")
  switch(ui,"Polski")
  assert(ui.savedLanguage()=="plPL" and not ui.find("Na dystans").enabled)
  assert(ui.find("WEJŚCIE","Label") and ui.find("Zasięg ogona","Label"))
  assert(ui.find("Stań dalej","Label") and ui.find("40 GRACZY","Label"))
  click("Pełna taktyka")
  click("2 - Lot")
  assert(ui.find("Unik w bok","Label") and not ui.find("Zasięg ogona","Label"))
  switch(ui,"English")
  assert(ui.find("Dodge sideways","Label") and not ui.find("2 - Air").enabled)
  switch(ui,"Polski")
  click("Tekst")
  assert(ui.find("Wyobraź sobie","Label"))
  click("3 - Lądowanie")
  assert(ui.find("Po każdym","Label"))
  click("Moje notatki")
  local note="Zażółć gęślą jaźń"
  ui.typeNote(note)
  switch(ui,"English")
  assert(ui.editor.text==note and ui.notes.Onyxia==note)
  local reload=create(ui.notes,nil,"plPL",ui.savedLanguage())
  assert(reload.find("Personal Notes"))
  local pl=create(nil,nil,"plPL")
  assert(pl.find("Moje notatki") and not pl.savedLanguage())
  assert(pl.addon.L("Unknown")== "Unknown")
  assert(create(nil,nil,"xxXX").find("Personal Notes"))
  local de=create(nil,nil,"deDE")
  assert(de.find("Notizen"))
  de.click("DE  ^")
  assert(not de.find("Deutsch").enabled)
  de.click("DE  ^")
  assert(not de.find("English"))
  de.click("Barrow Deeps")
  de.click("Khalith")
  de.click("Startpositionen")
  de.click("Taktik")
  de.click("2 - Fixate")
  assert(de.find("Laufweg","Label"))
  switch(de,"Polski")
  assert(de.find("Trasa ucieczki","Label"))
  switch(de,"Deutsch")
  assert(de.find("Laufweg","Label") and de.savedLanguage()=="deDE")
  de.click("DE  ^")
  de.open()
  de.open()
  assert(de.find("DE  ^") and not de.find("Polski"))
  assert(create(nil,nil,"enUS",de.savedLanguage()).find("Notizen"))
  for _,locale in ipairs({"esES","esMX"}) do
    local es=create(nil,nil,locale)
    assert(es.find("Mis notas") and es.find("ES  ^"))
    es.click("A distancia")
    es.click("Mapa inicial")
    es.click("Estrategia")
    es.click("2 - Vuelo")
    assert(es.find("Esquiva lateral","Label"))
    switch(es,"English")
    assert(es.find("Air phase","Label"))
    switch(es,"Español")
    assert(es.find("Fase aérea","Label") and es.savedLanguage()=="esES")
    assert(create(nil,nil,locale,"enUS").find("Personal Notes"))
    assert(create(nil,nil,"enUS",es.savedLanguage()).find("Mis notas"))
  end
  local fr=create(nil,nil,"frFR")
  assert(fr.find("Mes notes") and fr.find("FR  ^"))
  fr.click("Distance")
  fr.click("Plan de départ")
  fr.click("Stratégie")
  fr.click("2 - En vol")
  assert(fr.find("Esquive latérale","Label"))
  switch(fr,"English")
  assert(fr.find("Air phase","Label"))
  switch(fr,"Français")
  assert(fr.find("Phase aérienne","Label") and fr.savedLanguage()=="frFR")
  assert(create(nil,nil,"frFR","enUS").find("Personal Notes"))
  assert(create(nil,nil,"enUS",fr.savedLanguage()).find("Mes notes"))
  for _,locale in ipairs({"deDE","esES","frFR"}) do
    local entries=ui.addon.locales[locale]
    for source in pairs(pl.addon.locales.plPL) do
      local value=entries[source]
      assert(value and value~="" and (#source<=50 or value~=source),locale.." / "..source)
    end
  end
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
  switch(pl,"English")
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
