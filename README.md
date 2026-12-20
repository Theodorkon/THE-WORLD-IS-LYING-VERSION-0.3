# Wegweiser – 3D-Campusplan Martin-Buber-Oberschule (Prototyp)

Interaktiver Wegweiser für neue Schülerinnen, Schüler und Eltern: 3D-Campus,
Suche nach Räumen/Klassen/Lehrkräften, schnellste Route inklusive Etagenwechsel
und Anbindung an den WebUntis-Stundenplan (Demo-Daten).

Der Prototyp läuft **ohne Server und ohne Build-Schritt**: einfach
`index.html` doppelklicken. Es werden keine ES-Module und kein `fetch`
verwendet, damit auch `file://` funktioniert.

---

## Starten

1. `index.html` im Browser öffnen (Chrome, Edge, Firefox, Safari).
2. Optional mit lokalem Server, z. B.
   `python -m http.server 8000` → <http://localhost:8000/>.

Getestet mit Three.js r147 (mitgeliefert in `vendor/`).

### Bedienung

| Aktion | Funktion |
| --- | --- |
| Ziehen (linke Maus) | Karte drehen |
| Rechte Maus / Zwei-Finger | Verschieben |
| Scrollen / Pinch | Zoomen |
| Raum anklicken | Rauminfo + automatische Route |
| Suchfeld (`/`) | Raum, Gebäudeteil, Klasse oder Lehrkraft suchen |
| Etage EG / 1. OG / 2. OG / 3. OG / Alle | Etage einblenden bzw. alle Etagen gleichzeitig |
| Gebäudeteile | Gebäudeteil anklicken, um ihn mit erstem Raum zu fokussieren |
| Start-Auswahl | Startpunkt: Tor, Sammelplatz oder eigener Raum |
| „Barrierefrei“ | Route nur über Aufzüge |
| WebUntis-Karte | aktuelle/nächste Stunde, Raumwechsel-Route |
| Suchpille oben links | öffnet auf schmalen Bildschirmen die Seitenleiste und die Suche |
| `+` / `−` | hinein- bzw. herauszoomen |
| Maßstab unten rechts | Maßstab der aktuellen Zoomstufe |
| `Esc` | Auswahl/Route schließen (bzw. Seitenleiste schließen) |

---

## Grundlage: OpenStreetMap + Freiflächen-Skizze 2008

Der Prototyp kombiniert drei Quellen:

1. **OpenStreetMap** (ODbL 1.0) für die **realen Gebäudeumrisse**,
   Zufahrten, Parkplatz, Fußwege und Sportflächen. Die Geometrie wurde über
   die OSM-API geladen und mit einem lokalen Georeferenzpunkt in Meter
   umgerechnet.
2. **Bestandsskizze des Bezirksamts Spandau** (Dietzen + Teichmann
   Landschaftsarchitekten, August 2008) für die Freiflächen-Gliederung:
   Benennung von Höfen, Gärten, Spielflächen und Sammelplätzen. Sie liegt
   als `assets/raumplan.jpg` bei.
3. **Bestandsplan „Sanierung der Dächer“ vom 03.03.2016** (Bezirksamt
   Spandau) für Geschosszahlen und Traufhöhen, soweit OSM keine
   `building:levels` liefert. Quelle:
   <https://www.nachhaltige-erneuerung.berlin.de/falkenhagener-feld/martin-buber-oberschule-dachsanierung/plaene-grafiken>
   (PDF `MBO_Lageplan_zu_sanierende_Daecher_in_2017_2018.pdf`).

Die OSM-Umrisse sind **Lagepläne**, keine Etagengrundrisse. Sie zeigen die
echten Gebäudekörper mit ihren Vor- und Rücksprüngen, aber keine einzelnen
Klassenzimmer. Die Raumaufteilung und alle Raumnummern im Modell sind daher
weiterhin ein plausibles, **schematisches Demo-Layout**.

### Gebäude und Geschosse

Die Umrisse sind die realen OSM-Gebäudewege; die Geschosse stammen aus
OSM-Tags bzw. dem Dachplan 2016. Die Höhen sind Modellannahmen
(`Geschosse × 3,8 m` plus Sockel), keine amtlich vermessenen Traufhöhen.

| Modell-ID | OSM-Weg | Geschosse | Höhe | Nutzung im Modell |
| --- | --- | --- | --- | --- |
| `HG` | 105542852 | 4 (EG–3. OG) | 15,4 m | Hauptgebäude · Klassen, Verwaltung, Bibliothek |
| `K1` | 105542829 | 2 | 8,0 m | Kunst- und Bewegungsgebäude |
| `N` | 105542853 | 2 | 7,6 m | Nordtrakt · Klassen und Kurse |
| `M` | 1110731671 | 1 | 4,4 m | Verbindungsbau / Lehrerbereich |
| `E` | 1110731672 | 1 | 3,8 m | Anbau Technik / Hausmeister |
| `F` | 1110731673 | 1 | 3,6 m | Pavillon / Hausmeister |
| `K2` | 1110731674 | 2 | 9,0 m | Gymnasialsall / Veranstaltung |
| `GS` | 105449388 | 2 | 8,4 m | Grundschule im Beerwinkel |
| `MEN` | 105449387 | 2 | 7,8 m | Mensa und Hort |
| `G` | 105449390 | 2 | 9,5 m | Sporthalle |

Dazu kommen vier Tore (`g1`–`g4`), das Wegenetz im Freien, Pflanz- und
Spielflächen, der Rasensportplatz, zwei Hartplätze, Spielgarten, Beachball,
Ballspielplatz sowie Sammelplätze und der Meldeplatz.

**Wichtig:** Die Gebäudeumrisse sind real (OSM), die Geschosszahlen
plausibel belegt. Die Raumnummern (z. B. `HG201`) und die Innenwände sind
**Demo-Daten**: Sie werden als Rasterzellen in die echten Umrisse gelegt und
erst mit echten Etagengrundrissen ersetzt.

---

## Was der Prototyp zeigt

- **Campus-Geometrie aus OpenStreetMap** mit 10 Gebäuden (`HG`, `K1`, `N`,
  `M`, `E`, `F`, `K2`, `GS`, `MEN`, `G`), echten Umrissen, Zufahrten und
  Wegen, Toren, Höfen, Gärten und Sportflächen.
- **Kartenbild mit Tiefe**: Geschossbänder, Fassadensockel, Fenster, Türen und
  Vordächer an den realen Gebäudeteilen, eingefasste Wege, markierte
  Sportfelder, Baumschatten und ein dynamischer Maßstab.
- **Schematische Innenräume**: 140 Rasterräume in den echten Umrissen, auf
  bis zu vier Etagen (`HG` EG–3. OG, die übrigen Gebäude EG–1. OG bzw. EG).
  Die Raumkennungen und Raumzuschnitte sind Demo-Daten.
- **Aufgeräumte Beschriftung**: Gebäudeteile als kompakte Etagen-Badges,
  Zusatzlabels für Höfe und Spielflächen erst beim Hineinzoomen, Raumlabels
  nur auf der aktiven Etage und aus der Nähe.
- **Routensuche** mit Dijkstra über ein Knoten-/Kantennetz aus Außenwegen,
  Eingängen, Treppen, Aufzügen und benachbarten Räumen.
- **WebUntis-Demo**: Klasse 7b mit vier Stunden, inklusive Raumwechsel-Hinweis
  und direktem Routen-Button „von HG201 nach HG003“.
- **Barrierefreier Modus**: Treppen werden gesperrt, Aufzüge bevorzugt.
- **3D- und Draufsicht** (Draufsicht: Norden oben), klickbare Räume,
  Etagenfilter, dynamischer Kompass, Zoomtasten, responsives Layout mit
  Vollbildkarte und ausklappbarer Seitenleiste.

### Kartenbild und Ebenen

Damit die flachen Flächen (Campus, Straßen, Wege, Gärten, Sport- und
Spielfelder) auch aus großer Entfernung nicht flimmern, liegen sie in
definierten Höhenstufen übereinander und nutzen zusätzlich
`polygonOffset`. Die Reihenfolge von unten nach oben: Campus → Straße →
Parkplatz → Garten → Sport → Spiel/Bolz → Wege.

Die Etagenansicht zeigt bewusst nur die **aktive Bodenplatte** (plus EG als
Grundriss-Schatten). Halbtransparente Decken darüber würden die Raumfarben
auswaschen und im Tiefenpuffer mit den Raumplatten konkurrieren. Die
übrigen Geschosse bleiben als sehr transparente Außenhüllen und
Geschossbänder als Volumen erkennbar; in der Gesamtansicht sind alle
Raumplatten sichtbar.

Beschriftungen werden entzerrt: Gebäudeteile erscheinen als Badges mit
Kürzel und Geschossen (auf schmalen Bildschirmen nur mit Kürzel), Hof- und
Freiflächennamen erst ab einer bestimmten Kameradistanz, Raumlabels nur auf
der aktiven Etage und aus der Nähe. Die Kollisionsprüfung blendet
nachrangige Labels aus, statt sie überlappen zu lassen; am Kartenrand
angeschnittene Labels verschwinden ganz. Der Maßstab und die Kompassnadel
sitzen gemeinsam in der Kartenfußzeile.

---

## Dateien

```
index.html            App-Gerüst, UI, Skript-Reihenfolge
css/style.css         Layout, Panels, Labels, Responsive
js/data.js            Reale OSM-Gebäudeumrisse, generierte Demo-Räume,
                      Tore, Hofwege, Bäume, Plätze, Sammelplätze
js/graph.js           Graphaufbau, Dijkstra, Wegbeschreibung
js/webuntis.js        Demo-Stundenplan + echter WebUntis-JSON-RPC-Client
js/scene.js           Three.js-Szene, Labels, Auswahl, Route, Kamera
js/app.js             UI-Logik: Suche, Panels, Etagen, Events
assets/raumplan.jpg   Bestandsskizze (Lageplan, August 2008)
vendor/three.min.js   Three.js r147 (UMD)
vendor/OrbitControls.js
```

### Datenfluss

`data.js` (Campus + Räume) → `graph.js` (Knoten/Kanten, Routing) →
`scene.js` (3D-Darstellung, Labels, Raycasting) → `app.js` (UI).
`webuntis.js` liefert den Stundenplan; die UI verknüpft Stunden mit Räumen und
Routen.

### Koordinaten

Die OSM-Koordinaten werden in `js/data.js` mit einem festen Georeferenzpunkt
(`lat 52.5479`, `lon 13.1562`) in Meter umgerechnet:

```js
x = (lon - 13.1562) * 67800    // Ost
z = (52.5479 - lat) * 110574   // Süd
y = Höhe                       // Meter
```

Der Ursprung liegt am Georeferenzpunkt, **Planoben ist Norden**. Die
Draufsicht zeigt Norden oben und Osten rechts. Das Schulgelände liegt
dadurch etwa zwischen `x = -100 … 150` und `z = -130 … 130`; die
Sportflächen reichen bis `x ≈ 240`.

---

## Kartendaten & Attribution

- **Gebäudeumrisse, Zufahrten, Wege, Parkplatz, Sportflächen:**
  © OpenStreetMap-Mitwirkende, ODbL 1.0 –
  <https://www.openstreetmap.org/copyright>. Verwendete Wege u. a.
  `105542852` (HG), `105542829` (K1), `105542853` (N), `1110731671` (M),
  `1110731672` (E), `1110731673` (F), `1110731674` (K2), `105449388` (GS),
  `105449387` (MEN), `105449390` (G) sowie die Grundstücke `1290541571`
  (MBO) und `120945735` (Grundschule).
- **Freiflächen-Gliederung und Benennung:** Bezirksamt Spandau,
  Dietzen + Teichmann Landschaftsarchitekten, August 2008 (als
  Nutzervorlage bereitgestellt).
- **Geschosse und Traufhöhen:** Bezirksamt Spandau,
  „MBO – Lageplan zu sanierende Dächer in 2017/2018“, Bestandsplan vom
  03.03.2016, veröffentlicht unter
  <https://www.nachhaltige-erneuerung.berlin.de/falkenhagener-feld/martin-buber-oberschule-dachsanierung/plaene-grafiken>.

**Hinweis:** Die Außenkörper folgen den realen OSM-Umrissen, die
Innenraumaufteilung ist schematisch. Für einen echten Einsatz müssen die
Etagengrundrisse der Schule eingetragen werden (siehe unten).

---

## Routing

Knoten: Tore (`g1`–`g4`), Sammelplätze (`a:sammel-hg`, …), Hofwege (`y0`,
`y1`, …), Türen (`d:HG`), Außenpunkte (`o:HG`), Treppen (`s:HG:2`),
Aufzüge (`e:HG:2`), Räume (`r:HG201`).

Kantengewichte (Dijkstra):

- Gehen: Länge in Metern
- Treppe: × 2,2 (plus 15 s pro Etage in der Gehzeit)
- Aufzug: × 1,3 + 12 (plus 25 s pro Etage)
- Barrierefrei: Treppenkanten werden ignoriert

Gehzeit = Weg / 1,35 m/s + Aufschläge; unter 5 m Mindestzeit 10 s.

Da die echten Umrisse keine gezeichneten Flure enthalten, werden die Räume
eines Gebäudes und einer Etage über ihre nächsten Nachbarn (≤ 11,5 m)
verbunden. Treppe und Aufzug bilden je Etage eine kleine
Erschließungszone; der Hauseingang hängt nur im EG daran. So bleibt jede
Route innerhalb des Gebäudes, ohne eine erfundene Flurgeometrie zu zeichnen.

### Räume anpassen

Räume werden aus den echten Gebäudeumrissen erzeugt. Jedes Gebäude in
`js/data.js` hat `parts` (ein oder mehrere Polygone in Metern), `levels`,
`height`, `roomTarget`, optional `cell` sowie `names` bzw. `hallNames`:

```js
{
  id: 'M', name: 'M · Verbindungsbau', levels: 1, height: 4.4,
  roomTarget: 4, cell: 5.2, entranceHint: [-42, -62.4],
  parts: [POLY([[-41.6, -62.6], [-34.9, -61.6], ...])],
  names: [['Lehrerzimmer', 'office'], ['Besprechungsraum', 'office']]
}
```

Der Generator legt ein Raster über den Umriss und schrumpft jede Zelle, bis
sie vollständig im Polygon liegt. Dadurch bleiben auch H-, L- und
Kreuzgrundrisse frei von auslaufenden Raumplatten. Raum-IDs setzen sich aus
Gebäude, Etage und laufender Nummer zusammen (`HG201` = HG, 2. OG, Raum 01).
Für Hallen (`K2`, `G`) wird statt des Rasters eine große Innenfläche
erzeugt. Neue Gebäude werden einfach als weiterer Eintrag in `BUILDINGS`
ergänzt; Treppe, Aufzug und Eingang werden aus `entranceHint` und dem
inneren Punkt des größten Polygons abgeleitet.

---

## WebUntis

Der Prototyp nutzt **Demo-Daten** (Klasse 7b) in `js/webuntis.js`. Die
Umschaltung „Uhrzeit der Demo“ simuliert verschiedene Tageszeiten. Die
Demo-Räume `HG101` (HG, 1. OG), `HG201` (HG, 2. OG), `HG003` (HG, EG,
Biologie) und `G001` (Sporthalle, EG) existieren im generierten Raumsatz.

Der echte Client (`WebUntisClient`) ist vorbereitet, aber nicht aktiv:
JSON-RPC gegen `…/WebUntis/jsonrpc.do?school=…` mit `authenticate`,
`timetable`, `logout`.

Wichtig für den Echtbetrieb:

1. **Kein Login im Browser.** Zugangsdaten und Session gehören in einen
   kleinen Server-Proxy (WebUntis erlaubt kein CORS für Browser-Aufrufe).
2. Proxy gibt nur die für die Navigation nötigen Felder zurück:
   Raum, Klasse, Fach, Beginn/Ende – keine Noten, Fehlzeiten oder
   personenbezogenen Zusatzdaten.
3. Einwilligung/Datenschutz mit der Schule klären (DSGVO), Session-Timeout
   und Zugriffsprotokollierung vorsehen.
4. `WebUntisClient` in `js/webuntis.js` auf die Proxy-URL zeigen lassen
   (`options.proxy`) und `getStatus`/`progress` durch die echten Daten ersetzen.

---

## Grenzen des Prototyps

- Die OSM-Umrisse sind real, aber die Innenwände, Türen und Raumgrößen sind
  schematisch und nicht vermessen. Raumnummern sind Demo-Daten.
- `HG` hat vier Etagen (EG–3. OG), die übrigen Gebäude zwei bzw. eine; das
  Untergeschoss ist nicht modelliert.
- Keine Echtzeit-Position (kein Indoor-Tracking, keine Beacons).
- WebUntis nur als Demo; kein echter Login, keine Vertretungspläne.
- Keine offiziellen Fluchtweg- oder Barrierefreiheitsdaten.
- Die Route ist eine Empfehlung, keine offizielle Beschilderung.

## Nächste Schritte

1. Echte Etagengrundrisse (EG–3. OG, PDF/CAD) besorgen und den
   Rastergenerator durch die amtlichen Raumgeometrien ersetzen.
2. Türen, Treppenhäuser und Raumwechsel pro Etage verifizieren.
3. WebUntis-Proxy aufsetzen und Demo-Daten ersetzen.
4. Optional: Stundenplan als Tagesliste, Lieblingsräume, QR-Codes an
   Eingängen, Offline-PWA.
