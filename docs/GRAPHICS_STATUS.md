# Grafikstand: Was muss übersetzt werden?

Diese Seite beantwortet die Frage „wie viele Grafiken/Tilesets fehlen noch?“
ohne Spielbytes zu veröffentlichen. Sie enthält nur Zählwerte und Kategorien,
keine extrahierten Bild- oder Textdaten.

## Kurzfassung

**Es müssen keine Tilesets übersetzt werden.** Tilesets sind Terrain-,
Gebäude- und Hintergrundkacheln; sie enthalten keinen übersetzbaren Text.
Übersetzt werden nur **Schrift-Atlanten**, also Grafikblöcke, in denen Wörter
als Pixel gebacken sind.

Stand des Grafik-Audits (Build `gfx13`):

| Größe | Anzahl |
|---|---|
| referenzierte LZ77-Grafikblöcke in der ROM | 10.010 |
| davon entpackt und per OCR geprüft (256 B–32 KiB) | 5.214 |
| OCR-Treffer mit buchstabenartigen Zeichen | 104 |
| daraus bestätigte Textkandidaten | 13 |
| fertig übersetzt und nativ belegt | 3 |
| als „kein Text“ belegt (`skip`) | 4 |
| Text bestätigt, Übersetzung offen (`todo`) | 5 |
| unklar, native Screen-Probe nötig (`candidate`) | 1 |
| geprüfte Blöcke ohne übersetzbaren Text | 5.110 |
| nicht im OCR-Fenster (1–4 Kacheln bzw. >32 KiB) | 4.796 |

Die 4.796 nicht geprüften Blöcke sind fast ausschließlich sehr kleine
Kacheln (unter 256 Byte) sowie drei sehr große Blöcke. Dort wird kein Dialog
erwartet; endgültig bewiesen ist das aber erst nach einer Sichtprüfung.

## Die 5 offenen Textgrafiken

1. **Link-Fehlerhinweis** – englischer Hinweis auf eine fehlerhafte
   GBA-Verbindung.
2. **Link-Übertragungshinweis** – „nicht ausschalten / Kabel nicht ziehen“.
3. **Trainerpass-Ordenseite** – Beschriftungen der Ordensseite; teilt die
   Routine mit dem bereits übersetzten Trainerpass und wird vor der Arbeit
   gegen diesen geprüft.
4. **PC-/Box-Menü** – Beschriftungen wie Daten-, Team- und Box-Aktionen.
5. **Copyright-Zeile** – Firmennamen bleiben unverändert, der Satz kann
   deutsch werden.

Der eine **unklare Kandidat** sind mögliche Button-Glyphen. Die
Bildbeschreibung liest dort Wörter, die native OCR stützt das aber nicht; ohne
Screen-Probe wird daraus keine Übersetzung abgeleitet.

## Methode und Grenzen

1. LZ77-Blöcke aus der ROM entpacken und als indizierte PNG rendern.
2. Native OCR plus Bildprüfung; nur Treffer mit klaren Glyphen zählen.
3. Bei Verdacht: echte Spielszene aufnehmen und den Screen nativ belegen.
4. Erst dann Text neu setzen, Byte-Identität der Ersatzprobe prüfen und die
   Änderung mit SHA-256 und Screen-Beleg dokumentieren.

Die Zählung ist eine **Obergrenze für Textkandidaten**, keine
Übersetzungsquote. Ein großer Teil der 104 OCR-Treffer sind Muster, Symbole
oder Falsch-Positive; deshalb bleibt die Zahl der echten Atlanten klein.

## Werkzeuge

Die Arbeit läuft mit [Glyphwerk](https://github.com/pokemon-unbound-de/glyphwerk):

- `glyphwerk gfx stripfont` – einen bekannten Schriftstreifen vermessen und
  neuen Text byte-genau setzen.
- `glyphwerk gfx stripfont-scan` – in einem großen Blatt tile-aligned
  Kandidatenboxen finden (Vorschlag, kein Beweis).
- `glyphwerk gfx stripfont-batch` – viele Labels validieren, erst dann
  schreiben.

## Status ehrlich

- Menschliches Review: **0**.
- Übersetzungen: KI-Entwürfe, `review: "ai"`.
- Release-Freeze bis **09.12.2026**; die fünf offenen Grafiktexte werden
  danach gesetzt und neu gebaut.
- Es gibt keinen Mid-/Late-Game-Save; native Belege müssen aus Kaltstart oder
  frühen Spielständen kommen.
