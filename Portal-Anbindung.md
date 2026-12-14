# Arsenal ↔ Portal (Punkteshop)

Branch `Nilia-Arsenal-2.0-Portal`, abgeleitet von `Nilia-Arsenal-2.0-Alpha`. Das Portal pflegt die Arma-DB, das Script liest nur.
Ränge kommen aus dem Portal, die Waffenklassen aus den Tabellen, die Spieler-Items (von Hand vergeben oder im Punkteshop
gekauft) ebenfalls aus der DB. Ohne Datenbank läuft alles wie bisher.

## Voraussetzungen

1. Im Portal unter Adminpanel › Missionen › Arsenal einmal „Tabellen einrichten“ (legt `Rang_Zahl`, die Waffenklassen-Tabellen
   und `Arsenal_Spieler` an, macht die SteamID eindeutig).
2. Dort den Import der Waffenklassen aus dem Arsenal-ZIP ausführen und den Rang-Abgleich einschalten.
3. extDB3 auf dem Server zeigt mit `[Database]` in der `extdb3-conf.ini` auf dieselbe Datenbank wie bisher.
4. Wer eine `CfgRemoteExec`-Whitelist in der Mission nutzt: `Nilia_fnc_DB_ArsenalAnfrage` (Client → Server) und
   `Nilia_fnc_DB_ArsenalAntwort` (Server → Client) freigeben.

## Einstellungen

Alles Datenbank-Spezifische steht zentral in `Addons/Nilia_DB/functions/fn_DB_Config.sqf` (läuft als preInit):
`Nilia_DB_Prefix` (Tabellen-Präfix, aktuell `EuDef_`), `Nilia_DB_Datenbank` (Abschnitt in der `extdb3-conf.ini`),
`Nilia_DB_Protokoll` und `Nilia_DB_Waffenklassen` (welche Waffenklasse aus welcher Tabelle `<Präfix>Arsenal_<Tabelle>` kommt).

## Ablauf

| Wann | Wer | Was |
|---|---|---|
| Missionsstart | Server | `Nilia_fnc_DB_LadeWaffenklassen` liest alle 10 Waffenklassen-Tabellen und verteilt sie als `Nilia_DB_ArsenalPaare` an alle Clients (dort HashMap `Nilia_DB_Arsenal`, Stufen 0–7), auch an später verbundene. |
| Spieler ist da | Client → Server | Rang und Spieler-Items holen (`Nilia_DB_Rang`, `Nilia_DB_SpielerItems`). Damit setzt `Nilia_fnc_Arsenal_setGlobalRang` beim Laden des Loadouts an der Fahne den Rang. |
| Arsenal neu laden | Client → Server | Rang und Spieler-Items frisch lesen, Bausteine und Arsenal neu bauen (siehe Arsenal-Cache). |
| Verbinden | Server | Nutzertabelle wie bisher: nur `Name` und `Letzter_Login`; neue Zeilen per `INSERT IGNORE`. Rang und Rang_Zahl schreibt nur das Portal. |

Die Stufen-Dateien `Klassen/<Waffenklasse>/fn_Klassen_<Waffenklasse>_<Stufe>.sqf` liefern jetzt den DB-Stand und nur ohne
Datenbank ihre eingebaute Liste. Die Klassen-Funktionen (`fn_Arsenal_Klasse_*.sqf`) zählen die Stufen weiter selbst zusammen,
Items, Kleidung, Basis-Items und Missions-Items (`Nilia_MNS_<Waffenklasse>`) bleiben im SQF.

## Arsenal-Cache

Das persönliche Arsenal wird nicht mehr bei jedem Öffnen berechnet.

| Ereignis | Bausteine + DB-HashMap | Gebautes Arsenal | Datenbank-Anfrage |
|---|---|---|---|
| Join | – | – | ja, einmal (Rang, Spieler-Items) |
| Allererstes Loadout | bauen | bauen | nein |
| Weitere Loadouts | bleiben | bleibt | nein |
| Arsenal öffnen, gleiche `Nilia_Klasse` | bleiben | wiederverwenden | nein |
| Arsenal öffnen, andere `Nilia_Klasse` | bleiben | neu bauen (aus den Bausteinen) | nein |
| Respawn | bleiben | bleibt (nur dem neuen Spielerobjekt zugewiesen) | nein |
| Mausrad-Aktion „Arsenal zurücksetzen / neu laden (Datenbank)“ an der Loadout-Fahne | neu bauen | neu bauen | ja (Rang, Spieler-Items) |

- **Bausteine** (`Nilia_fnc_Arsenal_Bausteine`): jede Funktion der Kategorien `Nilia_Arsenal_Rang_*` liegt als `Nilia_AB_<Name>` vor, die Basis-Items als `Nilia_AB_Basis`.
  Die Klassen-Funktionen lesen diese Variablen über `Nilia_fnc_Arsenal_Baustein`.
- **DB-Waffenklassen als HashMap:** Der Server verteilt ein Paket `Nilia_DB_ArsenalPaare`, der Client baut daraus `Nilia_DB_Arsenal`
  (Waffenklasse → Stufe → Items). Die Stufen-Dateien lesen über `Nilia_fnc_Arsenal_DBPool`, ohne DB gilt die eingebaute Liste.
- **Gebautes Arsenal** (`Nilia_fnc_Arsenal_Bauen`): Schlüssel `Nilia_Klasse`, Ablage in `Nilia_Arsenal_Cache`.
- **Öffnen:** `Nilia_fnc_Arsenal_Oeffnen` (`Nilia_fnc_Arsenal_Calculate` leitet dorthin weiter).
- **Zurücksetzen:** `Nilia_fnc_Arsenal_NeuLaden`, nur als Mausrad-Aktion an der Loadout-Fahne (`Nilia_fnc_Loadout`). Setzt einen Debug-Rang zurück und übernimmt den Rang neu aus der DB. Meldet im Chat Rang und Anzahl
  der eigenen Items aus der DB; schlägt das Lesen fehl, steht der Grund im Server-RPT (`[Paul] Datenbankfehler`), jede Anfrage auch als `[Paul] Arsenal-Anfrage`.
- Waffenklassen-Tabellen liest der Server weiterhin nur beim Missionsstart.

## Regeln

- **Rang:** `Rang_Zahl` zur SteamID; keine Zeile = 0. Ein Item ist sichtbar, wenn `Rang_Zahl` mindestens seine Stufe ist.
- **Spieler-Items:** je Zeile zuerst `Nur_Waffenklassen`, dann `Ausser_Waffenklassen` (Komma-Liste der Waffenklassen,
  z. B. `Kompakt1,Kompakt2`); ist keine Beschränkung gesetzt, gilt das Item in jeder Waffenklasse (auch wenn `Alle = 1`).
  `Klassenname` darf mehrere Klassennamen enthalten. Maßgeblich ist `Nilia_Waffenklasse` der gewählten Rolle.
  Prüfen: `Nilia_Arsenal_SpielerItemsPruefung` in der Debug-Konsole. Abgelaufene Zeilen löscht das Portal.
- **Ohne Datenbank** (Editor, Einzelspieler ohne extDB3): Rang aus dem Spielernamen, eingebaute Waffenklassen-Listen,
  keine eigenen Items (außer dem Testeintrag für `_SP_PLAYER_`).
- **Tabelle fehlt oder Abfrage schlägt fehl:** diese Waffenklasse nutzt ihre eingebaute Liste; steht im Server-RPT.
- **Debug-Fahne:** Klasse oder Rang setzen verwirft das gebaute Arsenal, es wird beim nächsten Öffnen neu berechnet. Ein dort gesetzter Rang bleibt bis zum Zurücksetzen an der Loadout-Fahne.

## Missionsvariablen

| Variable | Wirkung |
|---|---|
| `Nilia_MNS_PlayerItemsIgnore` (true/false oder 1/0) | Spieler-Items aus; es gelten nur Zeilen mit `Immer_erlaubt = 1`. |
| `Nilia_MNS_RangAusName` (true/false oder 1/0) | Übergang: Wer im Portal noch kein Steam-Konto verknüpft hat (kein Rang geschrieben), bekommt den Rang aus dem Namen statt 0. Standard aus. |

Beide müssen auf den Clients gesetzt sein, z. B. in der `init.sqf` der Mission:
`missionNamespace setVariable ["Nilia_MNS_PlayerItemsIgnore", true];`

## Prüfen

- Server-RPT nach dem Start: `[Paul] Waffenklassen aus der Datenbank geladen: N Einträge.`
- Im Spiel (Debug-Konsole): `Nilia_DB_WaffenklassenStand` → `[Anzahl, nicht geladene Tabellen]`, `Nilia_DB_Rang` → `[Rang_Zahl, vom Portal gesetzt]`.
- Testfälle: Editor ohne extDB3 (alles wie bisher) · Server mit DB (Rang aus dem Portal, Hinweis beim Laden des Loadouts) ·
  im Portal ein Spieler-Item vergeben, an der Loadout-Fahne „Arsenal zurücksetzen / neu laden (Datenbank)“ wählen und das Arsenal öffnen · Mission mit `Nilia_MNS_PlayerItemsIgnore = true`.

## Geänderte Dateien

- `Nilia_DB`: `fn_DB_Init` (Präfix, Bereit-Flag, Waffenklassen laden, Rang beim Start), `fn_DB_RegisterPlayer` (Präfix, `INSERT IGNORE`),
  neu `fn_DB_Query` (extDB3 asynchron mit Abholen in Teilen), `fn_DB_LadeWaffenklassen`, `fn_DB_ArsenalAnfrage`, `fn_DB_ArsenalAntwort`.
- `Nilia_Arsenal`: `fn_Arsenal_Calculate` (holt vor dem Öffnen frische Daten), `fn_Arsenal_PlayerItems` (aus der DB; die fest
  eingetragenen SteamIDs sind raus, wie im Plan entschieden), `fn_Arsenal_setGlobalRang` (DB-Rang zuerst), neu `fn_Arsenal_RangAusDB`,
  `fn_Arsenal_RK_Debug` (Debug-Rang bleibt), die 80 Stufen-Dateien der 10 Waffenklassen.
