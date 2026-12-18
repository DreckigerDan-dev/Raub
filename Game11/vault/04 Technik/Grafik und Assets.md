# Grafik und Assets

Tags: #technik #grafik

## Warum Platzhalter

Lieber ein fertiges Spiel mit einfacher Grafik als ein halbes mit schöner Grafik. Platzhalter
sind keine Notlösung, sie sind der Plan: Jedes Haus beginnt als einfache Form.

## Kulisse und betretbar

- Eine Reihe mit **10 Häusern**.
- Acht davon sind Kulisse: Fassade, Fenster, Tür, kein Innenraum. Du kommst nicht hinein.
- Zwei in der Reihe sind betretbar: der **Kiosk** und das **Privathaus**.
- Tankstelle und Juwelier stehen einzeln und sind auch betretbar.
- Warum: Ein Innenraum kostet etwa zehnmal so viel Arbeit wie eine Fassade. Kulisse gibt
  Stadtgefühl für fast keinen Aufwand. Betretbar ist nur, was dem Spiel dient.

## Der Baukasten (Kit)

Jedes Teil liegt als eigene kleine Szene in `assets/kit/`. Die Stadt setzen wir daraus
zusammen.

| Teil | Form | Anzahl |
| --- | --- | --- |
| Haus-Fassade | Kiste 8 x 6 x 8 m mit Dach | 10 |
| Fenster | Fläche mit Leuchtfarbe | 4 bis 8 pro Haus |
| Haustür | Kiste 1 x 2 m | 1 pro Haus |
| Schaufenster | große helle Fläche | bei Läden |
| Straßenlaterne | Pfosten und Leuchte | alle 15 m |
| Mülltonne | Zylinder | zufällig |
| Schild, Neonreklame | Fläche mit Leuchtfarbe | zufällig |
| Baum | Zylinder und Kugel | zufällig |
| Auto als Kulisse | zwei Kisten | zufällig |
| Zaun | Kiste mit Latten | Hinterhöfe |

## Wie wir bauen

1. Einmal im Godot-Editor: ein Haus als Szene bauen, mit Material und Kollision.
2. Diese Szene 10-mal aufstellen, mit anderer Farbe, Höhe und Fensterzahl.
3. Fassaden ohne Innenraum: nur eine Kiste mit Fensterflächen.
4. Betretbare Häuser: gleiche Fassade, aber mit echtem Innenraum und Türöffnung.

Warum im Editor und nicht im Code: Du kannst jedes Haus anfassen, verschieben und färben.
Im Code gebaute Häuser kann man nicht mit der Maus bearbeiten.

## Der Nacht-Look

Der Look kommt fast nur aus Licht, nicht aus Modellen:

1. **Dunkles Umgebungslicht** in Blau, dazu Mondlicht von oben.
2. **Leuchtende Fenster**: etwa ein Drittel der Fenster leuchtet selbst.
3. **Straßenlaternen**: warmes Gelb, mit Schatten. Höchstens 6 gleichzeitig.
4. **Nebel**: dichter als am Tag, blau.
5. **Bloom**: Leuchten blühen leicht aus.
6. **Nasse Straße**: dunkler Belag, wenig Rauheit, spiegelt das Licht.
7. **Neonreklame**: zwei bis drei Schilder, die leuchten und flackern.

## Assets gratis erzeugen

Vier Wege, alle kostenlos:

1. **Selbst im Code** (machen wir): `scripts/textures.gd` erzeugt Ziegelmauer, Asphalt und
   Gehwegplatten als Textur. Keine Dateien, keine Lizenz, keine Downloads.
2. **Kostenlose Pakete mit Lizenz CC0**: Kenney (kenney.nl), Quaternius, Poly Haven,
   ambientCG. CC0 heißt: kostenlos benutzen, auch im fertigen Spiel, ohne Namensnennung.
   Gut für Autos, Möbel, Schilder, fertige Texturen, Himmelbilder.
3. **Blender** (kostenlos): eigene Modelle bauen, als `.glb` speichern, in Godot importieren.
   Braucht Lernzeit, lohnt sich nur für besondere Teile.
4. **Bilder erzeugen lassen** (Buffy): für Poster, Graffiti, Reklametafeln. Kein Text im
   Bild, der wird unscharf.

## So tauschen wir später

Jedes Teil liegt als Szene in `assets/kit/`. Wenn ein CC0-Modell besser aussieht, ersetzen wir
nur diese Szene. Karte, Positionen und Logik bleiben gleich.

## Werkzeuge

| Weg | Wann | Kosten |
| --- | --- | --- |
| Godot-Formen: Kisten, Zylinder, Flächen | jetzt, M2 | 0 |
| Godot-Materialien mit Leuchten | jetzt, M2 | 0 |
| Kostenlose Pakete (Kenney, Quaternius, Poly Haven) | später, für Autos, Schilder, Texturen | 0, Lizenz CC0 |
| Blender, eigene Modelle | später, wenn etwas Eigenes nötig ist | 0, aber Lernzeit |

## Regeln

- Keine gekauften Assets. Nur selbst gebaut oder CC0.
- Jedes Teil ist eine eigene Szene mit klarem Namen.
- Größen und Farben über Variablen, nicht fest im Modell.
- In Version 1 keine Texturen außer Farben und Leuchten.

## Ablauf

1. Teststraße mit Nachtlicht bauen, damit du den Look siehst. Erledigt am 14. Dezember 2026:
   `scenes/street_test.tscn`, gebaut von `scripts/street_test.gd`. Provisorisch im Code,
   in M2 wird daraus der Baukasten mit Szenen in `assets/kit/`.
2. Wenn der Look passt: Straßen und Häuser nach [[Karte]] aufbauen.
3. Später einzelne Teile durch CC0-Modelle ersetzen, ohne die Karte umzubauen.

## Verwandte Notizen

[[Karte]] · [[Technik und Aufbau]] · [[Meilensteine]]
