# Technik und Aufbau

Tags: #technik

## Warum Godot 4.8

- Kostenlos und ohne Lizenz.
- Gutes 3D für kleine Projekte.
- Ein Klick für die Windows-.exe.
- Ich kann Szenen und Skripte als Text schreiben und im Editor prüfen.
- Godot 4.8 ist die aktuelle stabile Version (10. Dezember 2026).

## Warum keine andere Engine

- Unity: große Installation, Lizenzkonto, langsamer für uns.
- Unreal: zu groß und schwer für einen PC und ein kleines Team.
- Browser-Engine: du wolltest eine .exe.

## Programmiersprache

GDScript. Es ist Teil von Godot, kurz und leicht zu lesen.

## Grafik

- Eigene Formen: Kisten, Zylinder, Kugeln, Flächen mit Farben.
- Mehr Details als reine Klötzchen: Dächer, Fenster, Türen, Schilder, Leitungen,
  Bordsteine, Mülltonnen, Bäume.
- Keine gekauften Modelle, keine fremden Texturen.
- Figuren: einfache Körper mit Kopf, Armen, Beinen. Keine Animationen in Version 1.

## Ordner

```
project.godot
scenes/    Szenen: main, player, cop, car, shop, apartment
scripts/   GDScript nach Bereichen: player, ai, systems, ui
data/      Zahlen: Preise, Zielwerte, Waffen
vault/     diese Planung
```

## Warum diese Ordnung

Weil Systeme getrennt bleiben müssen. Wanted, Geld, Speichern und KI liegen je in eigener
Datei. So können wir ein System ändern, ohne das andere zu beschädigen.

## Speichern

Eine Datei im Spielordner (user://save.json): Geld, Upgrades, Wanted, Zielzustände.
Warum JSON: lesbar, leicht zu prüfen, kein Extra-Werkzeug.

## Systemanforderung

Windows 10 oder 11, 64 Bit, Grafikkarte mit Vulkan 1.0. Sonst OpenGL-Modus.

## Verwandte Notizen

[[Steuerung]] · [[Meilensteine]] · [[Nicht in Version 1]]
