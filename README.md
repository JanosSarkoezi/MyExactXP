# MyExactXP

Ein schlankes, übersichtliches World-of-Warcraft-Addon zur genauen Anzeige deiner **Erfahrungspunkte (EP)** in Prozent mit zwei Nachkommastellen direkt auf dem Bildschirm.

## Features

* **Präzise EP-Anzeige:** Zeigt deinen aktuellen Fortschritt mit zwei Nachkommastellen und Komma als Dezimaltrennzeichen an (z. B. `42,75%`).
* **Minimalistisches UI:** Kompakter Text-Frame ohne überflüssige Elemente; im entsperrten Zustand mit dunklem Hintergrund zum einfachen Positionieren.
* **Frei verschiebbar:** Der Frame lässt sich mit der linken Maustaste an jede gewünschte Position ziehen.
* **Position & Lock-Status speichern:** Die gewählte Position und der Sperrzustand werden in `ExactXPDB` gespeichert.
* **Automatisches Ausblenden auf Max-Level:** Wenn dein Charakter die Maximalstufe erreicht hat und der Frame gesperrt ist, wird die Anzeige ausgeblendet.
* **Performant:** Rein Event-basierte Aktualisierung (`PLAYER_ENTERING_WORLD`, `PLAYER_XP_UPDATE`, `PLAYER_LEVEL_UP`) ohne `OnUpdate`.
* **Slash-Command:** Schnelles Sperren, Entsperren und Zurücksetzen über `/ex`.

## Installation

1. Erstelle im Addon-Verzeichnis deines WoW-Clients einen Ordner namens `MyExactXP`:

   ```
   World of Warcraft/<flavor>/Interface/AddOns/MyExactXP/
   ```

2. Lege folgende Dateien in diesem Ordner ab:
   * `MyExactXP.lua`
   * `MyExactXP.toc`
   * `README.md` (optional)

3. Starte WoW neu oder führe im Spiel `/reload` aus.

## Nutzung

* **Verschieben:** Halte die **linke Maustaste** auf dem entsperrten Frame (sichtbarer dunkler Hintergrund) gedrückt und ziehe ihn an die gewünschte Stelle.
* **Position sperren / entsperren:**
  ```
  /ex
  ```
  oder
  ```
  /ex lock
  ```
* **In die Bildschirmmitte zurücksetzen:**
  ```
  /ex reset
  ```

## Lizenz

Zur freien persönlichen Nutzung und Anpassung.
