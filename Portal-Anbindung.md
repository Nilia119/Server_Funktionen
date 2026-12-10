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

## Ablauf

| Wann | Wer | Was |
|---|---|---|
| Missionsstart | Server | `Nilia_fnc_DB_LadeWaffenklassen` liest alle 10 Waffenklassen-Tabellen und verteilt sie als `Nilia_DB_Klasse_<Waffenklasse>_<Stufe>` (0–7) an alle Clients, auch an später verbundene. |
| Spieler ist da | Client → Server | Rang holen (`Nilia_DB_Rang`). Damit setzt `Nilia_fnc_Arsenal_setGlobalRang` beim Laden des Loadouts an der Fahne den Rang. |
| Arsenal öffnen | Client → Server | Rang und Spieler-Items frisch lesen (Käufe während der Mission kommen also an), dann wie bisher rechnen und öffnen. |
| Verbinden | Server | Nutzertabelle wie bisher: nur `Name` und `Letzter_Login`; neue Zeilen per `INSERT IGNORE`. Rang und Rang_Zahl schreibt nur das Portal. |

Die Stufen-Dateien `Klassen/<Waffenklasse>/fn_Klasse_<Waffenklasse>_<Stufe>.sqf` liefern jetzt den DB-Stand und nur ohne
Datenbank ihre eingebaute Liste. Die Klassen-Funktionen (`fn_Arsenal_Klasse_*.sqf`) zählen die Stufen weiter selbst zusammen,
Items, Kleidung, Basis-Items und Missions-Items (`Nilia_MNS_<Waffenklasse>`) bleiben im SQF.

## Regeln

- **Rang:** `Rang_Zahl` zur SteamID; keine Zeile = 0. Ein Item ist sichtbar, wenn `Rang_Zahl` mindestens seine Stufe ist.
- **Spieler-Items:** je Zeile `Alle = 1`, oder `Nur_Waffenklassen`, oder `Ausser_Waffenklassen` (Komma-Liste der Waffenklassen,
  z. B. `Kompakt1,Kompakt2`); nichts gesetzt zählt wie Alle. Maßgeblich ist `Nilia_Waffenklasse` der gewählten Rolle.
  Abgelaufene Zeilen löscht das Portal.
- **Ohne Datenbank** (Editor, Einzelspieler ohne extDB3): Rang aus dem Spielernamen, eingebaute Waffenklassen-Listen,
  keine eigenen Items (außer dem Testeintrag für `_SP_PLAYER_`).
- **Tabelle fehlt oder Abfrage schlägt fehl:** diese Waffenklasse nutzt ihre eingebaute Liste; steht im Server-RPT.
- **Debug-Fahne:** Ein dort gesetzter Rang bleibt beim Öffnen des Arsenals stehen, bis das Loadout neu geladen wird.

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
  im Portal ein Spieler-Item vergeben und das Arsenal neu öffnen · Mission mit `Nilia_MNS_PlayerItemsIgnore = true`.

## Geänderte Dateien

- `Nilia_DB`: `fn_DB_Init` (Präfix, Bereit-Flag, Waffenklassen laden, Rang beim Start), `fn_DB_RegisterPlayer` (Präfix, `INSERT IGNORE`),
  neu `fn_DB_Query` (extDB3 asynchron mit Abholen in Teilen), `fn_DB_LadeWaffenklassen`, `fn_DB_ArsenalAnfrage`, `fn_DB_ArsenalAntwort`.
- `Nilia_Arsenal`: `fn_Arsenal_Calculate` (holt vor dem Öffnen frische Daten), `fn_Arsenal_PlayerItems` (aus der DB; die fest
  eingetragenen SteamIDs sind raus, wie im Plan entschieden), `fn_Arsenal_setGlobalRang` (DB-Rang zuerst), neu `fn_Arsenal_RangAusDB`,
  `fn_Arsenal_RK_Debug` (Debug-Rang bleibt), die 80 Stufen-Dateien der 10 Waffenklassen.
