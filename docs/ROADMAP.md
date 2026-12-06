# Roadmap

## Text

- [x] Vollständige KI-Erstübersetzung (12.741 Einträge).
- [x] 0 echte Zeilenüberläufe in 16 Kategorien.
- [ ] Erste menschliche Review-Runde (Ziel: die sichtbarsten 10 %).
- [ ] Kanon-Abgleich für alle Attacken, Fähigkeiten, Items und Orte.

## Grafik

- [x] Trainerpass, Titel-Starttext, Summary-Labels.
- [x] Native VRAM-Beweise und Pointer-Prüfung.
- [ ] Verbleibende Menü- und Warnbilder klassifizieren.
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
      auf 204 Einträge = 1,601 %, davon 29 als ganzer Puffer wörtlich.
- [ ] Bot lernt Story-Ziele und läuft mehrere Areale ohne Save.
- [ ] Laufzeitabdeckung über 10 %.

## Release

- [ ] Patch nach dem Freeze (09.12.2026).
- [ ] Signierte Prüfsummen und Patch-Anleitung.
- [ ] Credits für alle Reviewer und Tester.