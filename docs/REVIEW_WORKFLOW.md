# Review-Workflow

## Drei Schichten

1. **Deterministisch:** Glyphwerk prüft Zeilenbreite, Seitenzahl, Steuerzeichen, Platzhalter, Glossar und Zeichensatz. Diese Prüfungen sind reproduzierbar und offline.
2. **KI-Entwurf:** Ein Sprachmodell schreibt den deutschen Text. Jeder Entwurf bleibt `review: "ai"`.
3. **Mensch:** In der Werkstatt bestätigen oder verbessern Reviewer den Text. Erst dann fällt die KI-Markierung.

## Karte lesen

Jede Karte zeigt:

- englische Quelle und deutschen Entwurf,
- Kategorie und Fenster (Dialog, Kampf, Menü, Item, ...),
- Zeilenbreite in Pixeln und erlaubte Zeilenzahl,
- Glossar- und Platzhalterprüfung,
- Kommentare und Bestätigungen.

## Was du prüfen solltest

- **Bedeutung:** Sagt der deutsche Text dasselbe wie das Original?
- **Kanon:** Stimmen Pokémon-, Attacken-, Fähigkeits-, Item- und Ortsnamen?
- **Ton:** Klingt es wie ein Pokémon-Spiel und nicht wie eine Übersetzungsdatei?
- **Passung:** Bleibt der Text in der Box, ohne Zeilen zu sprengen?
- **Steuerzeichen:** Bleiben `\n`, `\l`, `\p` und Platzhalter an einer sinnvollen Stelle?

## Breite und Umbruch

Ein Umbruch darf sich gegenüber dem Englischen ändern. Die Werkstatt misst den deutschen Text mit den echten Fontbreiten und dem Fenster der Kategorie. Ein Text, der passt, ist erlaubt, auch wenn er anders umbricht.

## Freigabe

`--consensus 2` bedeutet: zwei Menschen müssen bestätigen. Eine einzelne Stimme reicht nicht. Die Werkstatt schreibt die Namen in `reviewed_by`; `l10n stats` zählt sie.

## Datenschutz

Die Werkstatt bindet standardmäßig nur an `127.0.0.1`. Für eine öffentliche Instanz werden Katalog und Datenbank getrennt von diesem Repository betrieben. Reviews enthalten keine ROM- oder Save-Daten.