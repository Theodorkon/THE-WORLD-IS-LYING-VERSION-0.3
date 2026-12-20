# THE WORLD IS LYING – Spielanleitung (Version 0.3 „The World Gets Crazier“)

Ein Cartoon-Plattformer über eine Welt, die ihre eigenen Regeln austrickst.
Du spielst **Glitchy**, begleitet (und angeflunkert) von **Mr. Glitch** – und der
ist ausgesprochen kreativ, wenn es darum geht, dir das Leben schwer zu machen.

Die Welt ist lila, türkis, gelb und orange, alles läuft direkt im Browser
(PC und Smartphone) – ohne Konto, ohne Installation, ohne Internet.

---

## 1. Spiel starten

### Für Spielerinnen und Spieler (einfachste Variante)

1. Doppelklick auf **`SPIEL_STARTEN.bat`** im Projektordner.
   Das öffnet `dist\index.html` im Standardbrowser (Chrome, Edge oder Firefox).
2. Alternativ: `dist\index.html` direkt doppelklicken oder in den Browser ziehen.

Das Spiel besteht aus einer einzigen HTML-Datei und läuft komplett offline.
Der Fortschritt wird lokal im Browser gespeichert (localStorage) – pro Level
gibt es Bestzeit, Sterne und „geschafft“-Häkchen.

> Hinweis: Wird der Browser-Speicher geleert oder ein anderer Browser verwendet,
> ist der Fortschritt zurückgesetzt. Das ist normal.

### Für Entwicklerinnen und Entwickler

Voraussetzung: Node.js (getestet mit Node 22).

```bash
npm install        # einmalig: Abhängigkeiten installieren
npm run dev        # Entwicklungsserver mit Live-Reload (http://localhost:5173/)
npm run build      # erzeugt dist/index.html (eine einzige Datei, offlinefähig)
```

Der Spielcode liegt in `game/src/`. Es gibt keine kostenpflichtigen
Abhängigkeiten und keine externen Grafiken oder Sounds: Alle Bilder werden zur
Laufzeit per Canvas gezeichnet, alle Geräusche per Web Audio synthetisiert.

---

## 2. Steuerung

### PC (Tastatur)

| Taste | Funktion |
| --- | --- |
| `A` / `D` oder `←` / `→` | Laufen (bei aktivem Spiegel vertauscht!) |
| `Leertaste` oder `W` / `↑` | Springen (länger halten = höher) |
| `R` | Level am letzten Checkpoint neu starten |
| `Esc` oder `P` | Pause (inkl. Ton- und Lautstärke-Regler) |
| `Enter` | Dialoge weiterklicken |

### Smartphone / Tablet (Touch)

- Unten links: zwei Pfeil-Knöpfe für **links** und **rechts**.
- Unten rechts: großer gelber Knopf **SPRUNG** (halten für einen höheren Sprung).
- Dialoge: antippen. Pause über den Knopf oben rechts.
- Das Spiel passt sich Hoch- und Querformat an. Im Hochformat siehst du
  oberhalb der Touch-Knöpfe den Hinweis-Streifen, wenn gleich die Steuerung
  verrücktspielt.

### Allgemein

- **Mr. Glitch** labert dich in einer Sprechblase oben rechts voll – nett,
  aber nie ganz ehrlich. Die Sprüche passen zur jeweiligen Situation.
- **Checkpoint-Flaggen** leuchten auf, sobald du sie erreichst. Stürzt du in
  einen Abgrund, geht es genau dort weiter.
- Die **Zielanzeige** („ZIEL“) oben links sagt dir, was gerade zu tun ist.

---

## 3. Die Level

Im Menü wählst du mit den vier Knöpfen **1 Trust**, **2 Upside**,
**3 Control** und **4 Nothing** ein Level aus. Level 1 („Trust Issues“) ist das
bekannte Abenteuer aus Version 0.1/0.2 und bleibt unverändert. Die Level 2–4
kannst du frei anwählen; sie bauen aufeinander auf.

### Level 1 – Trust Issues

Das Original: Böden, die weglaufen, eine unsichtbare Wand mit Geheimweg und
ein Ausgang, der nicht immer da ist, wo man ihn erwartet. Augen offen halten!

### Level 2 – Upside Down

Hier fällt man nach oben. **Schwerkraft-Schilder** drehen die Schwerkraft um:
Glitchy fällt zur Decke, landet dort (mit Drehung, Staub und Sound) und läuft
kopfüber weiter. Die Schilder funktionieren in beide Richtungen.
Ganz nebenbei lernst du die ersten **Schwund-Plattformen** kennen.

### Level 3 – Control Issues

- **Spiegelsteuerung:** Ein rosa Schild warnt dich mit „GLEICH SPIEGELVERKEHR!“,
  danach sind links und rechts für ein paar Sekunden vertauscht (Status-Chip
  „SPIEGEL …s“). Danach wird alles automatisch wieder normal.
- **Fahrplattform:** fährt gemütlich hin und her und nimmt dich mit.
- **Takt-Plattformen:** nur zeitweise stabil – sie kündigen das Ausblenden mit
  Blinken an.
- **Feder-Wechsler:** wechselt zwischen stabil und federnd. Auf der federnden
  Variante wirst du hoch geschleudert.
- **Falscher Ausgang:** sieht aus wie der echte Ausgang … ist er aber nicht.

### Level 4 – Trust Nothing

Die große Prüfung: Spiegelsteuerung, Schwerkraft-Kopfstand, Takt-Plattformen
an der Decke, Schwund-Plattformen, Fahrplattform, Feder-Wechsler und der
falsche Ausgang – alles in einem Level. Hier ist wirklich nichts so, wie es
scheint. (Okay, fast nichts.)

---

## 4. Die Lügner-Mechaniken im Überblick

| Mechanik | So erkennst du sie | Was du wissen solltest |
| --- | --- | --- |
| **Schwerkraft-Schild** | Rundes Schild mit Pfeilen ↑↓ | Berühren dreht die Schwerkraft sofort um. An der Decke kannst du normal laufen und springen. |
| **Spiegelung** | Warnschild ↔, Hinweis „GLEICH SPIEGELVERKEHR!“ | Erst Warnung, dann sind Links/Rechts für einige Sekunden vertauscht. Der Touch-Knopf wird rot (Warnung) bzw. gelb (aktiv), die Pfeile drehen sich um. |
| **Fahrplattform** | Plattform mit Pfeilen ↔ | Fährt zwischen zwei Punkten hin und her. Stehen bleiben und mitfahren! |
| **Schwund-Plattform** | Wackelt, wenn du darauf stehst | Bricht nach kurzem Stehen weg und taucht nach etwa zwei Sekunden wieder auf. Nicht trödeln! |
| **Takt-Plattform** | Uhr-Symbol, blinkt vor dem Ausblenden | Nur eine Weile stabil, dann kurz weg. An der Decke gibt es sie auch – praktisch, wenn die Schwerkraft nach oben zeigt. |
| **Feder-Wechsler** | Wechselt zwischen fest und gepolstert-federnd | Auf der federnden Variante wirst du hoch geschleudert. Im richtigen Moment landen! |
| **Falscher Ausgang** | Sieht aus wie eine offene Tür | Beim Berühren: „FALSCH!“, Teleport zurück zum letzten Checkpoint und ein frecher Spruch von Mr. Glitch. Der echte Ausgang ist woanders – meistens weiter rechts. |
| **Checkpoint** | Flagge mit Stern | Wird beim Vorbeilaufen aktiviert. Nach einem Sturz oder falschem Ausgang geht es hier weiter. |

---

## 5. Sieg, Sterne und Fortschritt

- Am **echten Ausgang** (Tür mit wirbelndem Portal und gelbem Schein) ist das
  Level geschafft. Es wartet eine Zusammenfassung mit Zeit, Stürzen, entlarvten
  Lügen, Sternen und – falls vorhanden – dem Geheimweg.
- **Sterne:** 0–1 Stürze = ★★★, 2–4 Stürze = ★★☆, mehr = ★☆☆.
- Danach kannst du **Nächstes Level**, **Nochmal spielen** oder zurück ins
  **Hauptmenü**.
- Im Menü zeigt jeder Level-Knopf ein Häkchen, sobald er geschafft ist. Unter
  dem Namen siehst du die Bestzeit mit Sternen (z. B. `Bestzeit 00:31 · ★★☆`).
- Alte Spielstände aus Version 0.2 werden automatisch übernommen.

---

## 6. Wenn etwas nicht klappt

| Problem | Lösung |
| --- | --- |
| `SPIEL_STARTEN.bat` meldet, `dist\index.html` fehle | Im Projektordner `npm install` und `npm run build` ausführen (siehe Abschnitt 1) oder `npm run dev` nutzen. |
| Kein Ton | Browser blockieren Ton oft bis zur ersten Eingabe – einmal klicken oder tippen. In der Pause lässt sich der Ton prüfen („Ton: An/Aus“) und die Lautstärke regeln. |
| Fortschritt weg | Der Browser-Speicher wurde geleert oder es ist ein anderer Browser bzw. privates Fenster. |
| Smartphone: Seite scrollt oder zoomt | Das Spiel ist für Touch eingerichtet; als Buchseite/Querformat im Browser öffnen und die Touch-Knöpfe unten benutzen. |
| Level 3/4 wirkt am Anfang zu schwer | Keine Sorge: Checkpoints sind großzügig verteilt, und Mr. Glitchs Sprüche sind es wert, gehört zu werden. |

---

## 7. Version

**0.3.0 – „The World Gets Crazier“**

- Neu: 3 Level (Upside Down, Control Issues, Trust Nothing), umkehrbare
  Schwerkraft, Spiegelsteuerung, vier Lügner-Plattformtypen, falscher Ausgang,
  situationsabhängige Mr.-Glitch-Sprüche, Level-Auswahl und Fortschritt pro Level.
- Enthalten aus 0.1: Level 1 „Trust Issues“ mit allen Täuschungen und dem Geheimweg.
- Enthalten aus 0.2: Mr. Glitch als Personality Update mit Sprechblase,
  Porträt, Sounds und Sprüchen.
