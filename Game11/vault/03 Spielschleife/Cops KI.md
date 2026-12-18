# Cops KI

Tags: #gegner #v1

## Warum

Weil ein Gegner, der nur dasteht, kein Gegner ist. Die KI muss einfach sein, aber lesbar:
du sollst verstehen, warum du erwischt wurdest.

## Zustände

1. **Patrouille**: läuft feste Wege auf der Straße.
2. **Verdacht**: geht zur letzten bekannten Position und schaut sich um.
3. **Verfolgung**: läuft dir nach, wenn er dich sieht.
4. **Angriff**: bleibt stehen, zielt, schießt in Abständen.
5. **Tot**: liegt auf dem Boden.

## Sinne

- Sichtweite 40 Meter.
- Sichtlinie wird geprüft: durch Wände sieht er nicht.
- Ein Schuss in der Nähe macht ihn aufmerksam (Radius 60 Meter).
- Er hört das Auto, wenn du nah an ihm vorbeifährst (später).
- Rennen macht keinen Lärm. Nur Schüsse und Autos.

## Auto-Verfolgung

- Ab Wanted 2 fährt ein Polizeiauto hinter dir her, auch wenn du im Auto sitzt.
- Es bleibt auf Abstand und hält an, wenn du aussteigst.
- Du entkommst ihm, wenn du 60 Meter Vorsprung hast oder es keine Sichtlinie mehr gibt.

## Balance-Hinweis

Zu Fuß ist der Spieler schneller als ein Cop (8 gegen 4,4 Meter pro Sekunde). Das ist
Absicht: Weglaufen kostet Zeit und Wanted bleibt stehen, aber es ist kein Kampf. Der
Druck kommt durch das Polizeiauto, Sperren und Wanted 3.

## Kampf

- Lebenspunkte: 70. Die Pistole macht 26 Schaden, also drei Treffer.
- Schaden 8 pro Treffer, Abstand 1 Sekunde, Streuung 5 Grad.
- Der Cop trifft nicht immer. Bewegung hilft dir.
- Cops schießen erst bei Angriff. Bei Verdacht rufen sie (später Sprachdatei).

## Warum keine Deckungssuche

Deckung suchen ist viel Arbeit und in einer Version mit wenigen Cops nicht nötig. Später
kann der Cop hinter Autos in Deckung gehen.

## Verwandte Notizen

[[Wanted und Polizei]] · [[Karte]] · [[Waffen und Ausrüstung]]
