# Roadmap

## Text

- [x] Vollständige KI-Erstübersetzung (12.741 Einträge).
- [x] 0 echte Zeilenüberläufe in 16 Kategorien.
- [ ] Erste menschliche Review-Runde (Ziel: die sichtbarsten 10 %).
- [ ] Kanon-Abgleich für alle Attacken, Fähigkeiten, Items und Orte.

## Grafik

- [x] Trainerpass, Titel-Starttext, Summary-Labels.
- [x] Native VRAM-Beweise und Pointer-Prüfung.
- [x] Verbleibende Menü- und Warnbilder klassifiziert: 3 done, 4 skip, 5 todo, 1 candidate; die übrigen ~5.110 LZ77-Grafiken sind Tilesets/Sprites ohne Text. Details: [GRAPHICS_STATUS.md](GRAPHICS_STATUS.md).
- [ ] 5 Textgrafiken nach dem Freeze übersetzen (2 Link-Warnungen, Trainerpass-Orden, PC-/Box-Menü, Copyright-Zeile).
- [ ] Automatische Strip-Ernte für weitere Atlanten (Glyphwerk `gfx stripfont-batch`).

## Bot

- [x] Kaltstart ohne Savestate bis ins Spiel.
- [x] Porymap-Weltimport für Kollision, NPCs, Warps und Connections.
- [x] Kaltstart-Route Schlafzimmer → Wohnzimmer → Pallet Town → Eichs Labor
      (Mama-Dialog gelöst; damals 133 Einträge = 1,044 % gesehen).
- [x] Starter-Auswahl, Rivale-Kampf und Labor-Ausgang ohne Save gelöst; der Bot
      erreicht Route 1, Vertania City und den Markt. Die frühere Softlock-Annahme
      war falsch (Dialogschleife, Eingaben wirken in textfreien Fenstern).
- [x] Oaks Paket im Markt abgeholt; Prof. Eich gibt Pokédex und Pokébälle.
      Die Dialoge sind als Trace belegt (17 Pufferstände); die Abdeckung steigt
      auf 264 Einträge = 2,072 %, davon 45 als ganzer Puffer wörtlich.
- [x] Route 2 und Viridian-Wald erreicht: alter Mann (Kaffee/Lehrkanal), Torhaus 15.0, Wald bei (29,62); der Waldtrainer bei (40,52) ist mit dem naiven Kampfverhalten noch nicht besiegt (Whiteout ins Center).
- [ ] Bot lernt Story-Ziele und läuft mehrere Areale ohne Save.
- [ ] Laufzeitabdeckung über 10 %.

## Release

- [ ] Patch nach dem Freeze (09.12.2026).
- [ ] Signierte Prüfsummen und Patch-Anleitung.
- [ ] Credits für alle Reviewer und Tester.