# Pokémon Radical Red auf Deutsch

Deutsche Fan-Lokalisierung von **Pokémon Radical Red 4.1** — patch-only, ohne ROMs, ohne Spielstände, ohne Spielbytes in Git.

Dieses Repository ist die **Review- und Koordinationsstelle**. Es enthält keine ROM, keinen Patch und keinen extrahierten Katalog. Die Übersetzungsdaten liegen lokal bzw. auf dem Review-Server und werden nicht versioniert.

## Stand (ehrlich)

| Bereich | Stand |
|---|---|
| Text | 12.741 Einträge vollständig als KI-Entwurf übersetzt |
| Menschliches Review | **0** — alle Einträge stehen auf `review: "ai"` |
| Zeilenüberläufe | **0** echte Überläufe in 16 Kategorien |
| Grafik | Trainerpass, Titel-Starttext und Summary-Labels nativ belegt; 5 weitere Textgrafiken identifiziert (2 Link-Warnungen, Orden, Box-Menü, Copyright), Übersetzung wartet auf den Freeze |
| Bot-Abdeckung | 364 von 12.741 Einträgen = **2,857 %** mit mindestens einer gesehenen Seite |
| Release | Freeze bis **09.12.2026**, danach erster Patch |

Details zum Grafikstand und zur Frage „wie viele Tilesets fehlen?“ stehen in [docs/GRAPHICS_STATUS.md](docs/GRAPHICS_STATUS.md).

Die 2,857 % sind **keine** Übersetzungsquote. Sie sagen, wie viele Katalogeinträge mindestens eine wörtlich im Textpuffer gesehene Seite haben: Schlafzimmer → Wohnzimmer (Mama-Dialog) → Pallet Town → Labor → Starterwahl → Rivale-Kampf → Route 1 → Vertania City → Markt (Oaks Paket) → **Pokédex von Prof. Eich** → Route 2 → Torhaus → Viridian-Wald. In Vertania kamen die Häuser 5.0 und 5.2, das Pokémon-Center 5.4 und der Pokémon-Markt 5.3 hinzu, auf Route 2 der DexNav-Assistent und im Wald-Süd ein Pokéball-Sammler, ein Potion-Item und der Käferbiss-Lehrer. Danach ist vorerst Schluss: Der Norddurchgang in Vertania ist story-gesperrt (ein Wachen-Script setzt die Figur auf (22,12) zurück), und der erzwungene Trainer im Wald ist mit Level-5-Startern nicht schlagbar. Die frühere Annahme eines Softlocks in der Starter-Szene war falsch: Es ist eine Dialogschleife, und Eingaben wirken in jedem textfreien Fenster. Der Weg ist ohne Savestate gelöst; die Oak-Dialoge liegen jetzt als Trace vor (17 Pufferstände). Kurze Standardseiten wie Danke! können mehrere Einträge gleichzeitig belegen, deshalb ist die Zahl eine Obergrenze für vollständig gesehene Szenen; 78 Einträge sind als ganzer Puffer wörtlich belegt. Übersetzt sind alle Einträge; menschlich geprüft ist keiner.

## Was hier entsteht

- Eine **Dialogwerkstatt**-Instanz für Radical Red. Reviewer lesen den deutschen Text im Spielkontext, sehen Zeilenbreite, Steuerzeichen und Glossarprüfung und bestätigen oder verbessern.
- Kuratierte **Fehlerberichte** mit Ort, Screenshot und kurzem Textausschnitt — ohne ROM-Uploads.
- Eine öffentliche **Roadmap** für Text, Grafik, Bot und Patch.

Die Werkstatt baut auf [Glyphwerk](https://github.com/pokemon-unbound-de/glyphwerk) auf, dem Werkzeugkasten aus dem Pokémon-Unbound-DE-Projekt. Der lokale Start ist in [docs/REVIEW_WORKFLOW.md](docs/REVIEW_WORKFLOW.md) beschrieben.

> Die öffentliche Werkstatt-Adresse wird hier eingetragen, sobald Nevio den Betrieb freigegeben hat. Bis dahin laufen Reviews über Issues und lokale Werkstatt.

## Mitmachen

1. **Textfehler melden:** Issue-Vorlage „Textfehler“ öffnen, Ort und einen kurzen Satz aus dem Spiel zitieren.
2. **Grafikfehler melden:** Issue-Vorlage „Grafikfehler“ mit Screenshot und Fundstelle.
3. **Reviewen:** Werkstatt lokal starten (siehe unten), Karten bestätigen oder verbessern. Jede Karte braucht zwei Bestätigungen, bevor `review: ai` verschwindet.

Bitte **keine ROMs, Patches, Spielstände oder kompletten Textkataloge** hochladen. Auch keine Links darauf. Das Projekt verteilt ausschließlich einen Patch gegen eine legal erworbene ROM.

## Lokale Werkstatt

```sh
git clone https://github.com/pokemon-unbound-de/glyphwerk
cd glyphwerk
python -m venv .venv && .venv/bin/pip install -e .
.venv/bin/glyphwerk l10n review \
  --catalog /pfad/zu/catalog.de.json \
  --profile profiles/firered_bpre.json \
  --glossary /pfad/zu/terms_de.json \
  --style review/style_de.json \
  --reviewer DEIN_NAME --consensus 2 \
  --out /pfad/zu/catalog.de.json --open
```

Der Katalog bleibt auf deinem Rechner. Die Werkstatt bindet nur an `127.0.0.1` und braucht kein Internet.

## Warum patch-only

Radical Red ist eine Fan-Modifikation. Wir verteilen weder ROM noch Patch-Inhalt, der gegen Rechte Dritter verstößt. Veröffentlicht wird später eine Patch-Datei, die auf eine eigene ROM angewendet wird. Details: [docs/DATA_POLICY.md](docs/DATA_POLICY.md).

## KI-Offenlegung

Die Entwürfe sind KI-unterstützt (DeepSeek über OVHcloud) und maschinell geprüft: Zeilenbreite, Seitenzahl, Steuerzeichen, Platzhalter, Glossar, Zeichensatz. Menschen entscheiden. Kein Eintrag gilt ohne menschliche Bestätigung als fertig.

## Nicht verbunden

Kein offizielles Projekt von Nintendo, Game Freak, Creatures oder den Rechteinhabern von Pokémon. Radical Red stammt von soupercell. Dieses Projekt steht in keiner Verbindung zu ihnen.