# Grundriss Stufe 1 (Grau-Vorlage)

## Warum

Ein fester Plan nimmt die Angst vor dem leeren Blatt. Alle Maße stehen fest.
Du tauschst nur graue Blöcke gegen eigene Modelle. Der Plan ist die Stadt,
die im Code schon steht, plus die Insel-Idee als Kulisse.

## Dateien

| Datei | Zweck |
| --- | --- |
| `scenes/city_grundriss.tscn` | Graue Startszene in Godot. Öffnen, ansehen, bearbeiten. |
| `docs/grundriss.svg` | Bild von oben für Browser oder Obsidian. |
| `tools/build_grundriss.gd` | Erzeugt Szene und Bild neu. Alle Maße stehen hier. |
| `tools/check_grundriss.gd` | Prüft die Szene (Marker, Boden, Spieler). |

## So fängst du an

1. Godot öffnen und das Projekt `D:\Game11` laden.
2. `scenes/city_grundriss.tscn` doppelklicken.
3. Im 3D-Fenster oben links die Ansicht auf **Oben** stellen. So siehst du den Plan von oben.
4. **F6** drücken. Du stehst als Spieler auf der Straße vor der Wohnung. WASD läuft, Maus dreht, Shift sprintet, Leertaste springt.
5. Ein Gebäude aussuchen, zum Beispiel `Kiosk`. Rechtsklick auf `Gebaeude/Kiosk` → Kindknoten hinzufügen → dein Modell (`.glb`) hineinziehen und an die Stelle des grauen Blocks setzen.
6. Wenn das Modell steht, den grauen Block `Baukoerper` ausblenden oder löschen. Die Gruppe `Kiosk` behält ihren Namen.
7. Marker nicht verschieben. Das Spiel findet sie später über den Namen.
8. Speichern. `scenes/main.tscn` bleibt die alte Karte als Ersatz.

Wichtig: Erst ein Gebäude fertig machen, dann das nächste. Nicht alles auf einmal.

## Lage der Stadt (Mitte = 0/0, Norden = −Z)

```
                     Nord (z = -125)
   +--------------------------------------------------+
   |   [4 Kiosk]           [8 Privathaus]             |
   |  [1][2][3]  Häuserreihe  [5][6][7]  [9][10]      |  z = -12
   |                                                  |
   |  Tankstelle                         Juwelier     |  z = -18
   |                                                  |
   |== Gehweg ======================================= |  z = -8,5
   |================= Hauptstraße ====================|  z = 0
   |== Gehweg ======================================= |  z = +8,5
   |     Neb.-Str.                     Neb.-Str.      |  x = -60 / +60
   |   [Hehler-Hof]     [Wohnung]                     |  z = +20
   |                    [Polizeiwache]                |  z = +45
   +--------------------------------------------------+
                     Süd (z = +125)
```

## Gebäude in der Stadt

| Gebäude | Mitte X | Mitte Z | Größe (B × T × H) | Hinweis |
| --- | --- | --- | --- | --- |
| Häuser 1–10 | −40 bis 32 (Abstand 8) | −12 | 8 × 8 × 6 | Häuser 4 = Kiosk, 8 = Privathaus |
| Kiosk | −16 | −12 | 8 × 8 × 6 | betretbar, erster Raub |
| Privathaus | 16 | −12 | 8 × 8 × 6 | betretbar, Beute |
| Wohnung | 10 | 20 | 7 × 5 × 3,2 | Start, sicher |
| Hehler-Hof | −16 | 20 | 12 × 10, Mauer 2,8 hoch | Tor im Norden, 4 m breit |
| Tankstelle | −75 | −18 | Shop 10 × 7 × 3,6; Dach 16 × 9 | Zapfsäulen bei x −78 und −72, z −9 |
| Juwelier | 68 | −18 | 9 × 7 × 3,8 | Vitrinen, Alarm |
| Polizeiwache | 20 | 45 | 18 × 10 × 8 | Kulisse, Cop-Start |

## Straßen

| Straße | Lage | Breite |
| --- | --- | --- |
| Hauptstraße | x −125 bis 125, Mitte z = 0 | 12 m |
| Gehwege Hauptstraße | z −11 bis −6 und 6 bis 11 | je 5 m |
| Nebenstraße West | x −66 bis −54, z −80 bis 80 | 12 m |
| Nebenstraße Ost | x 54 bis 66, z −80 bis 80 | 12 m |
| Gehwege Nebenstraßen | je 5 m links und rechts | 5 m |

## Ganze Welt (Inseln)

| Teil | X | Z | Stufe |
| --- | --- | --- | --- |
| Hauptinsel (Stadt) | −125 bis 125 | −125 bis 125 | 1 |
| Industrie-Insel | −330 bis −170 | −100 bis 100 | 2 (Kulisse) |
| Villen-Insel | 170 bis 330 | −100 bis 100 | 3 (Kulisse) |
| Brücke West / Ost | 45 m lang, 12 m breit | −6 bis 6 | gesperrt bis Stufe 2 / 3 |
| Absperrung | x = −123,5 und 123,5 | −6 bis 6 | Betonblöcke in Stufe 1 |

Die äußeren Inseln haben nur wenige graue Blöcke als Andeutung: Lagerhalle,
Werkstatt und Hafenkisten im Westen, drei Villen und eine Boutique im Osten.

## Marker

| Nr. | Name | X | Z | Zweck |
| --- | --- | --- | --- | --- |
| 1 | ApartmentStart | 10 | 20,4 | Spielerstart in der Wohnung |
| 2 | HehlerHof | −16 | 20 | Beute verkaufen und kaufen |
| 3 | KioskTheke | −16 | −10,4 | Tresen im Kiosk |
| 4 | KioskKasse | −14,8 | −10,4 | Kasse Kiosk (150 Geld) |
| 5 | TankstelleKasse | −77,5 | −15,4 | Kasse Tankstelle (300 Geld) |
| 6 | JuwelierVitrine | 68 | −17,4 | Vitrine Juwelier |
| 7 | PrivathausBeute | 16 | −15 | Beute im Privathaus |
| 8–10 | CopSpawn_1 bis _3 | 14 / 20 / 26 | 39,4 | Polizei startet hier |
| 11 | Sperre_West | −123,5 | 0 | Brücke West, offen ab Stufe 2 |
| 12 | Sperre_Ost | 123,5 | 0 | Brücke Ost, offen ab Stufe 3 |

Der Spieler startet in der Grau-Vorlage auf der Straße vor der Wohnung bei
(10 / 0,2 / 13,5). So steht er nicht in einem grauen Block.

## Regeln für deine Modelle

- 1 Einheit = 1 Meter. Boden bei y = 0. Nicht skalieren.
- Häuser nicht drehen außer um 90 Grad, damit die Türen zur Straße zeigen.
- Nur CC0-Teile verwenden. Texturen höchstens 2048 Pixel.
- Wände und Böden brauchen Kollision. Dünne Deko braucht keine.
- Türöffnungen mindestens 1,2 × 2,2 m. Keine Stufen.
- Kein festes Licht und kein Backen. Licht macht der Code.

## Neu erzeugen

Wenn sich ein Maß ändert, `tools/build_grundriss.gd` anpassen und neu laufen lassen:

```
"/d/SteamLibrary/steamapps/common/Godot Engine/godot.windows.opt.tools.64.exe" --headless --path . --script res://tools/build_grundriss.gd
"/d/SteamLibrary/steamapps/common/Godot Engine/godot.windows.opt.tools.64.exe" --headless --path . --script res://tools/check_grundriss.gd
```

Achtung: Das Neuerzeugen überschreibt `scenes/city_grundriss.tscn`. Eigene Modelle
also in einer Kopie der Szene setzen oder vorher sichern.
