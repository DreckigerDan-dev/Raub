# Kleinstadt – Spielzusammenfassung für ein lokales Modell

Dieser Text beschreibt das geplante Spiel vollständig und ohne Vorkenntnisse.
Alle Zahlen gelten für Version 1 (Stufe 1), außer es steht „später“ dabei.

## 1. Das Spiel in drei Sätzen

Du bist ein kleiner Gangster in einer fremden Kleinstadt. Du startest mit 150 Geld,
keiner Waffe und einem Zimmer als Basis. Durch Raubzüge, Flucht vor der Polizei,
Verkauf beim Hehler und Upgrades baust du dir ein Imperium auf.

## 2. Ziele des Spiels

- **Kurzfristig:** einen Raub planen, durchführen, mit Beute fliehen und beim Hehler
  zu Geld machen.
- **Mittelfristig:** Waffen und Werkzeug kaufen, schwerere Ziele angehen
  (Kiosk → Tankstelle → Privathaus → Juwelier).
- **Langfristig (Stufen 2 bis 5, später):** Bande, Drogen, Immobilien, Banken,
  ganzer Besitz der Stadt.

Was den Spieler antreibt: Aufstieg, Risiko, steigender Polizeidruck, Macht.
Ton: ernst, aber nicht brutal. Kleine Stadt, Nacht, Neonlicht, klare Farben.

## 3. Stufenplan

- **Stufe 1 (Version 1, wird gebaut):** Wohnung, ein Auto, Pistole, kleine Stadt,
  4 Ziele, Hehler, Darknet, Cops mit Wanted 0–3, Speichern. Spielzeit etwa 30–60 Minuten.
- **Stufe 2:** Gangs, Deal-Überfälle, Helfer, Autos klauen/verkaufen, Ruf, Weste.
- **Stufe 3:** Drogen, Schmuggel, mehrere Stadtteile.
- **Stufe 4:** Immobilien, Einkommen, Schutzgeld.
- **Stufe 5:** Banken, Großbank, große Coups mit Planung.

Regel: Eine Stufe ist fertig, wenn sie spielbar ist und gespeichert wird.

## 4. Kernschleife (das wiederholte Spiel)

1. In der Wohnung: Ziel wählen, Ausrüstung prüfen, Wanted abkühlen lassen.
2. Raus in die Stadt, zu Fuß oder mit dem Auto.
3. Maske aufsetzen (F): Der Raub beginnt. An der Kasse steigt das Geld, Wanted steigt mit.
4. Beute einsammeln. Cops kommen.
5. Fliehen: in die Wohnung oder zum Hehler-Hof (dort sinkt Wanted).
6. Beim Hehler: Wertsachen verkaufen, Waffen/Werkzeug kaufen.
7. Nächstes, schwereres Ziel.

Ein Durchgang dauert 1 bis 3 Minuten.

## 5. Die ersten 10 Minuten

- Du wachst im Hinterzimmer auf. Ein Kollege sagt zwei Sätze: „Der Hehler ist im
  Hinterhof. Bring Geld, dann bringt er dir eine Waffe.“ Dann geht er.
- Start: 150 Geld, kein Handy, keine Waffe. Die Sturmhaube liegt im Spind.
- Im Zimmer, alles mit E: Karte an der Wand (Ziele), Bett (speichern/schlafen),
  Spind (Ausrüstung, Beute, umziehen), Laptop (Darknet).
- Die Tür führt direkt auf die Straße. Kein Treppenhaus. Vor der Tür steht das Auto.
- Der Kiosk ist auf der Karte markiert und 60 m entfernt.
- Erster Raub: Kiosk. Maske auf, an die Kasse, 20 Geld pro Sekunde bis 150.
  Danach Maske ab, fliehen, Wanted in Wohnung oder beim Hehler abkühlen.
- Mit Startgeld + Kiosk-Beute reicht es für die Pistole (280) beim Hehler.
- Danach: Tankstelle, Pistole, Privathaus, Juwelier. Dann aufrüsten und wiederholen.
- Kein langes Tutorial. Der Spieler lernt durch Tun.

## 6. Welt und Karte

- Kleine Stadt, 250 x 250 m, begehbar. Grenzmauer bei ±118 m.
- Keine Passanten, kein Verkehr. Keine offene Welt.
- Orte in Stufe 1:

| Ort | X | Z | Zweck |
| --- | --- | --- | --- |
| Wohnung (Start, Hinterzimmer) | 10 | 20 | Basis: Bett, Spind, Laptop, Karte |
| Hehler-Hof | -16 | 20 | verkaufen, kaufen, sicher |
| Häuserreihe, 10 Häuser | -40 bis 32 | -12 | 8 Kulisse, Kiosk + Privathaus betretbar |
| Kiosk (Haus 4) | -16 | -12 | erster Raub, Kasse 150 |
| Privathaus (Haus 8) | 16 | -12 | Wertsachen, Alarm |
| Tankstelle | -75 | -18 | zweiter Raub, Kasse 300 |
| Juwelier | 68 | -18 | schwer, viele Wertsachen |
| Polizeiwache | 20 | 45 | Kulisse, Cops starten hier |
| Hauptstraße | 0 | 0 | |
| Nebenstraßen | -60 und 60 | 0 | |

- Jeder Raubort ist zu Fuß in 20 bis 40 s erreichbar, mit dem Auto in 5 bis 10 s.
- Sicherheitszonen: Wohnung und Hehler-Hinterhof. Dort steigt Wanted nicht,
  Cops betreten sie nicht.
- Kulisse: Laternen, Mülltonnen, Bäume, Zäune, Schilder, parkende Autos, Hinterhöfe.
- Geplanter Ausbau: höchstens 500 x 500 m. Die Karte kann der Spieler im Godot-Editor
  mit CC0-Assets bauen, der Code wird dazu geschrieben (Regeln siehe Abschnitt 16).

## 7. Spieler und Steuerung

- Erste Person. 100 Lebenspunkte. Laufen 5,2 m/s, Sprinten 8,2 m/s (ohne Ausdauer),
  Springen 6,8 m/s.
- Startgeld 150. Start ohne Waffe. Tragen: höchstens 6 Wertsachen (Geld zählt nicht).
- Tod: 10 % des Geldes verloren, Wiedergeburt in der Wohnung nach 3 s.

| Taste | Wirkung |
| --- | --- |
| W A S D | laufen |
| Maus | umsehen |
| Shift | sprinten |
| Leertaste | springen |
| Linke Maustaste | schießen |
| Rechte Maustaste | zielen (langsamer, genauer) |
| R | nachladen (1,9 s) |
| 1, 2 | Waffe wechseln |
| F | Maske auf und ab |
| E | interagieren: Geisel, Kasse, Beute, Hehler, Auto, Bett, Laptop, Spind |
| Tab | Karte |
| Esc | Pause, Maus frei |
| Im Auto: W Gas, S Bremse/rückwärts, A/D lenken, Leertaste Handbremse, E aussteigen |

Regeln: Keine Taste doppelt belegen. E macht alles, ein Hinweis am Bildschirm sagt was.
Esc hält das Spiel an.

## 8. Raub

- **Kein Timer, kein Balken.** Der Raub beginnt, wenn du die Maske aufsetzt (F).
  Er endet, wenn du gehst (Maske ab) oder stirbst. Du entscheidest, wie gierig du bist.
- Ablauf: rein in den Laden, Maske auf, an die Kasse stellen, Geld läuft, Cops kommen,
  rechtzeitig gehen, fliehen.
- Kasse: 20 Geld pro Sekunde (mit Brecheisen 30). Kiosk 150, Tankstelle 300.
- Am Tresen kannst du nicht schießen. Ein Treffer bricht den Griff ab (kein Beuteverlust,
  nur Zeitverlust).
- Wertsachen (Privathaus 1–3 Stück, Juwelier 3–5 Stück): jedes Stück greifen dauert
  2,5 s (Privathaus) bzw. 3 s (Juwelier), mit Brecheisen schneller. Höchstens 6 tragen.
- Ein Ziel ist nach dem Raub 10 Spielminuten gesperrt.
- Nachts (dunkel): Beute × 1,5.
- Lärm: Schüsse und Auto machen Lärm, Rennen nicht.

### Ziele

| Ziel | Kasse/Beute | Zeit pro Griff | Alarm | Geiseln | Werkzeug |
| --- | --- | --- | --- | --- | --- |
| Kiosk | 150 Geld | 20 Geld/s | Anruf nach 4 s | 1 Verkäufer | keins |
| Tankstelle | 300 Geld | 20 Geld/s | Anruf nach 4 s | 1 Angestellter | keins |
| Privathaus | 1–3 Wertsachen | 2,5 s pro Stück | nach 6 s | 1 Bewohner | Brecheisen |
| Juwelier | 3–5 Wertsachen | 3 s pro Stück | sofort | 1 Angestellter + 1 Kunde | Brecheisen |

### Wertsachen

| Ware | Wert | Verkauf beim Hehler (60 %) |
| --- | --- | --- |
| Schmuck | 200–500 | 120–300 |
| Elektronik | 80–200 | 48–120 |
| Silberbesteck | 150 | 90 |
| Uhr | 250 | 150 |

### Geiseln (E am Tresen)

1. **Bedrohen:** Er bleibt ruhig, ruft aber trotzdem die Polizei (spätestens nach
   20 Sekunden). Kein Kabelbinder nötig.
2. **Fesseln:** 1 Kabelbinder, 2 Sekunden. Kein Anruf, kein Alarm. Du hast Zeit.
3. **Töten:** Sofort Alarm, Wanted +2 Stufen. Viele Cops, keine Zeugen.

Kabelbinder: 40 Geld für 3 Stück beim Hehler, höchstens 6. Erst ab dem zweiten Raub nötig.
Stealth heißt hier: Raub ohne Schuss und ohne Alarm durch gefesselte Geisel.
Ein Alarm ist deine Entscheidung, kein Zufall.

## 9. Maske und Gesicht

- Schwarze Sturmhaube, liegt im Spind der Wohnung. F schaltet sie überall an und aus,
  auch in der Wohnung und beim Hehler.
- **Mit Maske:** Gesicht verdeckt. Nach einem Raub kennt dich niemand. Auf der Straße
  bist du verdächtig: Cops sehen dich 10 m weiter, und in ihrer Nähe steigt Wanted
  langsam, auch ohne Raub. In Wohnung und beim Hehler steigt nichts; der Hehler sagt
  nur „Nimm die Maske ab.“
- **Ohne Maske, kein Raub:** unauffällig, unbekannt.
- **Raub ohne Maske:** läuft genauso (20 Geld/s), aber dein Gesicht wird bekannt.
  Cops erkennen dich danach auf der Straße sofort und verfolgen dich.
  Wanted sinkt langsamer, solange das Gesicht bekannt ist.
- **Umziehen:** Im Spind E drücken, 4 Sekunden. Gesicht wieder unbekannt.
  Zwei Kleidungsstücke: eines getragen, eines im Spind. Neue Kleidung kostet 100 beim Hehler.

## 10. Wanted und Polizei

Anzeige als Sterne (0 bis 3), nicht als Zahl.

| Stufe | Polizei | Verhalten |
| --- | --- | --- |
| 0 | 2 Cops Patrouille | ruhig |
| 1 | 4 Cops | fahren zum Tatort und suchen |
| 2 | 6 Cops, Straßensperre, 1 Polizeiauto | Verfolgung, auch dein Auto |
| 3 | 8 Cops, Polizeiauto | schießen sofort |

- Während des Raubs: +1 Stufe alle 8 s (nach 24 s ist Stufe 3 erreicht).
- Schuss: +0,5 Stufe. Getöteter Cop: +1 Stufe.
- Ohne laufenden Raub steigt Wanted nicht weiter (außer Maske auf der Straße,
  bekanntes Gesicht).
- Abkühlung: nur in Wohnung oder Hehler-Hof, 1 Stufe pro 30 s.
  Trägst du Wertsachen, sinkt Wanted halb so schnell.
- Höchstens 8 Cops gleichzeitig. Cops kann man nicht ausrauben. Cops töten ist erlaubt,
  aber teuer (Wanted +1).
- Polizeiauto: fährt ab Stufe 2 hinter dir her, auch wenn du im Auto sitzt. Es hält an,
  wenn du aussteigst. Du entkommst ihm mit 60 m Vorsprung oder ohne Sichtlinie.

### Cops im Detail

- 70 HP, 8 Schaden pro Treffer, Schussabstand 1 s, Streuung 5°. Drei Pistolentreffer töten.
- Sichtweite: 40 m am Tag, 30 m in der Nacht, +10 m wenn du Maske trägst.
  Sichtlinie wird geprüft (Wände blocken).
- Schuss in der Nähe lockt sie an (Radius 60 m). Auto hört man, wenn du nah vorbeifährst.
- Laufen: Patrouille 2,6 m/s, Suche 3,2 m/s, Verfolgung 5,5 m/s (langsamer als du).
- Zustände: Patrouille → Verdacht (geht zur letzten bekannten Position, schaut sich um)
  → Verfolgung (läuft nach) → Angriff (bleibt stehen, zielt, schießt) → Tot.
- Cops schießen erst im Zustand Angriff. Keine Deckungssuche in Version 1.
- Patrouille am Tag 2 Cops, in der Nacht mehr (4).

## 11. Geld, Hehler, Darknet, Upgrades

- Geld ist Währung und Fortschritt. Preise sind fest, kein Handeln.
- **Hehler** im Hinterhof (bei der Wohnung): kauft alles zu 60 % vom Wert, feste Preise.
  Er ist immer da. Er verkauft Waffen, Munition, Werkzeug.
- **Darknet:** nur am Laptop in der Wohnung. Preise +20 % gegenüber Hehler, Bezahlung
  sofort, Lieferung dauert 2 Spielminuten, Paket landet im Spind. Größere Auswahl.
  Kein Überfall auf den Hehler, keine Straßenübergabe.
- Jedes Upgrade kaufst du einmal. Kein Stufenausbau in Version 1.

| Teil | Preis | Wirkung |
| --- | --- | --- |
| Pistole | 280 | schießen möglich, 26 Schaden, 12 Schuss, 0,105 s Abstand, 150 m |
| Schrotflinte | 900 | 60 Schaden nah, 6 Schuss, 0,9 s Abstand, 25 m |
| Pistolenmunition | 20 für 30 Schuss | nachkaufen |
| Schrotmunition | 15 für 8 Schuss | nachkaufen |
| Brecheisen | 150 | Kasse 30 statt 20 Geld/s, öffnet Türen und Vitrinen, laut |
| Tarnanzug | 600 | Wanted steigt 20 % langsamer |
| Kabelbinder | 40 für 3 | Geiseln fesseln, max 6 |
| Kleidung | 100 | Gesicht wieder unbekannt |
| Fluchtauto | 1500 | Auto 26 statt 20 m/s |
| Kugelsichere Weste | 1200 | halber Schaden (Stufe 2, nicht Version 1) |

- Zwei Waffen gleichzeitig tragen, Wechsel mit 1 und 2. Munition ist begrenzt.
- Nachladen dauert 1,9 s, in dieser Zeit kein Schuss.
- Tod kostet 10 % Geld (kein Totalverlust).
- Start ohne Waffe: Die Pistole ist das erste echte Ziel.

## 12. Auto

- Ein Auto in Version 1, steht an der Straße bei der Wohnung. E ein/aussteigen.
- Einfache Fahrphysik: Gas, Lenken, Handbremse, kein Schalten. Kamera hinter dem Auto.
- Im Auto siehst du weniger, Aussteigen dauert einen Moment, Cops erkennen dich schneller.
- Höchstgeschwindigkeit 20 m/s, Fluchtauto 26 m/s, Polizeiauto 16 m/s (80 % vom Fluchtauto).
- Einsteigen 0,5 s. Ein Sitz. Nachts Scheinwerfer an (du bist weiter zu sehen).
- Später (Stufe 2): Autos klauen und verkaufen, mehrere Polizeiautos.

## 13. Tag und Nacht

- 25 Minuten hell, 15 Minuten dunkel, voller Zyklus 40 Minuten.
- Start: Tag, etwa 10:00 Uhr. Dämmerung etwa 20 s.
- Tag: Beute 100 %, Cops sehen 40 m, 2 Cops Patrouille.
- Nacht: Beute 150 %, Cops sehen 30 m, mehr Cops, Scheinwerfer, Neonlicht, Regen möglich.
- Bett: bis zur nächsten Tageszeit schlafen (Tag ↔ Nacht), dauert nur einen Moment.
- Warum: Tag ist ruhig zum Lernen, Nacht ist kurz und wertvoll (mehr Risiko, mehr Beute).

## 14. Wohnung, HUD, Speichern

- Wohnung: sicherer Ort, Cops kommen nicht rein, Wanted sinkt nur hier und beim Hehler.
- Bett: speichern und Tageszeit wechseln. Spind: Ausrüstung/Beute lagern, umziehen.
  Laptop: Darknet. Karte an der Wand: Ziele markieren. Tür: in die Stadt.
- HUD: Lebenspunkte, Munition, Geld, Wanted-Sterne, Hinweis was E tut.
- Speichern: `user://save.json` am Bett. Inhalt: Geld, Ausrüstung, Wanted, Zielzustand,
  Gesicht bekannt, Kleidung, Uhrzeit. JSON, weil lesbar und leicht zu prüfen.

## 15. Nicht in Version 1 (später, Stufe 2–5)

Passanten und Verkehr, mehrere Städte/Stadtteile, Story/Dialoge/Sprecher, Multiplayer,
Autos klauen und verkaufen, Gangs und Deal-Überfälle, Drogen, Immobilien und Einkommen,
Bank/Großbank, Handy-Menü, Fahrzeugtuning, Figurenanimationen, große Waffenauswahl,
Ruf und Rang, Videokameras, Weste (Stufe 2), Wetter.

## 16. Technik, Grafik, aktueller Stand

- Engine: Godot 4.8 (Steam), Sprache GDScript. Ziel: Windows-.exe. Spielsprache: Deutsch.
- Projektname „Kleinstadt“, Ordner `D:\Game11`. Godot:
  `D:\SteamLibrary\steamapps\common\Godot Engine\godot.windows.opt.tools.64.exe`.
- Grafik: erste Person, „mehr Details“ als reine Klötzchen (Dächer, Fenster, Türen,
  Schilder, Leitungen, Bordsteine, Mülltonnen, Bäume), aber keine gekauften Assets.
  Nur selbst gebaut oder CC0 (Kenney, Quaternius, Poly Haven, ambientCG).
  Texturen im Code: `scripts/textures.gd` erzeugt Ziegel, Asphalt, Gehwegplatten.
- Ton kommt erst in M8. Keine Figurenanimationen in Version 1.
- Aufbau: Szenen in `scenes/`, Skripte in `scripts/`, Zahlen in `data/werte.csv`,
  Planung im Vault `vault/`.
- Geplante Zusammenarbeit Karte: Der Spieler darf die Karte im Godot-Editor mit
  CC0-Assets bauen, der Code kommt dazu. Regeln: 1 Einheit = 1 m, Mitte 0/0/0, Boden
  y = 0, nicht skalieren; feste Teile mit Kollision; leere Marker (Marker3D) mit festen
  Namen für Logik (z. B. ApartmentStart, KioskKasse, HehlerHof, CopSpawn_1); Kasse,
  Vitrine, Türen getrennt lassen; kein festes Licht/Backen (Tag/Nacht im Code);
  Türöffnung mindestens 1,2 m breit, 2,2 m hoch, keine Stufen; nur CC0, Texturen max 2k.

### Meilensteine

| Schritt | Inhalt | Stand |
| --- | --- | --- |
| M0 | Godot, Projekt, leere Szene | erledigt |
| M1 | Spieler FPS, Laufen, Springen, Schießen, HP, HUD, Zielscheiben | erledigt |
| M2 | Karte 250 x 250 m, Häuser, Läden, Straßen | erledigt |
| M3 | Maske, Kasse, Beute, Wertsachen, Geld, HUD-Anzeigen, Hehler-Verkauf | **nächster Schritt** |
| M4 | Cops: Patrouille, Sehen, Suchen, Schießen, Schaden, Tod | offen |
| M5 | Wanted 0–3, Verstärkung, Abkühlen | offen |
| M6 | Auto: Einsteigen, Fahren, Aussteigen | offen |
| M7 | Hehler, Darknet, Upgrades, Speichern | offen |
| M8 | Ton, Pause, Hauptmenü, .exe-Export | offen |

Aktueller Code: `scripts/player.gd` (FPS-Controller, Pistole 26 Schaden, 12 Schuss,
1,9 s Nachladen, Tracer, HP 100, Respawn), `scripts/city.gd` (Kartenbau mit Texturen,
Wohnung, Kiosk, Privathaus, Tankstelle, Juwelier, Hehler-Hof, Polizeiwache, Grenzmauer,
Lampen), `scripts/hud.gd` (HP, Munition), `scripts/textures.gd`. Tests:
`tools/check_scene.gd`, `tools/check_city.gd`, `tools/check_textures.gd` (Headless).
Noch nicht gebaut: Tag-Nacht-Wechsel, Türen, Cops, Wanted, Sicherheitszonen, Speichern,
Autofahren, Ton, .exe.

## 17. Offene Punkte und Unklarheiten

- Kartengröße: aktuell 250 x 250 m. Maximum-Vorschlag 500 x 500 m, noch nicht entschieden.
- Ob der Spieler die Karte selbst baut und wann, ist offen.
- Zwei Notizen widersprechen sich, als gültig gilt die Zahlentabelle:
  - Cops bei Stufe 1–3: Zahlentabelle sagt 4 / 6 / 8 Cops; die Wanted-Notiz nennt
    2 / 4 / 6 Cops.
  - Alarmzeit: Zahlentabelle sagt Anruf nach 4 s; die Geiseln-Notiz nennt 20 s Bedrohen.
  - Verfolgungsgeschwindigkeit Cop: Zahlentabelle 5,5 m/s; die Cop-Notiz nennt 4,4 m/s.
- „Nicht in Version 1“ führt Wetter und Tag-Nacht-Wechsel auf, aber der Tag-Nacht-Zyklus
  ist laut Entscheidungen und Zahlen fest für Version 1 eingeplant. Wetter bleibt später.
