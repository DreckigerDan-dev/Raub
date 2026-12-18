# Meilensteine

Tags: #technik #planung

## Warum

Damit wir immer etwas Spielbares haben. Jeder Schritt hat einen Test. Erst wenn der Test
klappt, kommt der nächste Schritt.

## M0 Vorbereitung

Godot 4.8 herunterladen, Projekt anlegen, leere Szene starten.
Test: das Fenster öffnet sich.

## M1 Spieler

Erste Person, laufen, springen, schießen, Lebenspunkte.
Test: 60 Sekunden laufen ohne Fehlermeldung, eine Zielscheibe fällt um.

## M2 Welt

Karte, Straßen, Gebäude, Wände, Wohnung.
Test: du kommst nicht durch Wände und fällst nicht durch den Boden.

## M3 Raub und Geld

Maske und Kasse: Beute läuft, Wanted steigt, Geld im HUD.
Test: ein Raub gibt Geld, das HUD zeigt es.

## M4 Cops

Patrouille, Sehen, Suchen, Schießen, Schaden, Tod.
Test: ein Cop findet dich und trifft dich.

## M5 Wanted

Stufen 0 bis 3, Verstärkung, Abkühlen im Versteck.
Test: Raub hebt die Stufe, Versteck senkt sie.

## M6 Auto

Einsteigen, fahren, aussteigen.
Test: 100 Meter fahren und aussteigen.

## M7 Fortschritt

Hehler, Darknet, Upgrades, Speichern.
Test: Neustart behält Geld und Ausrüstung.

## M8 Feinschliff

Sound, Pause, Hauptmenü, .exe-Export.
Test: die .exe startet auf deinem PC.

## Stand

- M0 erledigt: Godot 4.8 (Steam) gefunden, Projekt `Kleinstadt` liegt in D:\Game11.
- M1 erledigt am 14. Dezember 2026: Spieler läuft, springt, schießt, Zielscheiben fallen,
  HUD zeigt HP und Munition. Automatischer Test: `tools/check_scene.gd`.
- M2 erledigt am 14. Dezember 2026: echte Karte 250 x 250 m in `scripts/city.gd`,
  Häuserreihe mit 10 Häusern, Kiosk und Privathaus betretbar, Tankstelle, Juwelier,
  Hehler-Hof, Wohnung, Polizeiwache, Straßen mit Textur, Lampen, Grenzmauer.
  Test: `tools/check_city.gd` zeigt 361 Bauteile, 56 mit Textur, 113 feste Körper,
  25 Lichter, nichts außerhalb der Karte.
- M3 offen: Raub, Kasse, Beute, Geld, HUD.

## Spielbar

- Nach M3: erste spielbare Version.
- Nach M7: vollständige Version 1.

## Verwandte Notizen

[[Technik und Aufbau]] · [[Feature-Liste]] · [[Stufenplan]]
