//
//	Author: [EuDef]Nilia
//
//	Description:
//		Script zum Erstellen eines Spielerspezifischen Arsenals, basierend auf der aktuellen klasse und den Rang.
//
//	Parameter(s):
//                  0: Name des Objektes auf das das Arsenal angewendet werden soll
//
//	Returns:
//		BOOLEAN
//
//	Example:
//		[] call Nilia_fnc_Arsenal_Calculate
//		[this] call Nilia_fnc_Arsenal;
//
//Arsenal stand 27.10.2024

/*
Was muss passieren:
ERLEDIGT: Das Script muss auf einen Objekt eine aktion "Arsenal öffnen" erstellen, wenn ausgewählt, dann:
Script prüft den Spielernamen,
Script prüft den Rang,
Script prüft die "Globale Spieler Klasse",
Script ersetzt die Ergebnisse durch Items,
Script öffnet ein Arsenal Basierend auf den Egebnissen und Standard Items,
Hint "Klasse, Rang, Namesitems"
 Funktion "Admin" die allen Klassen >10 alle Items gibt z.B. eine Whitelist
*/

//if (!hasInterface) exitWith {};

// Portal-Anbindung: Vor dem Öffnen holt der Client beim Server frisch Rang_Zahl und Spieler-Items aus der Arma-DB
// (Käufe im Punkteshop kommen so auch während der Mission an). Gibt es keine Datenbank, gilt das bisherige Verhalten
// (Rang aus dem Namen, keine eigenen Items); antwortet der Server nicht binnen 5 Sekunden, der zuletzt bekannte Rang.

// Arsenal-Cache: Berechnet wird nur noch bei Klassenwechsel oder "Arsenal neu laden" an der Fahne,
// siehe Nilia_fnc_Arsenal_Bauen. Diese Funktion bleibt für alte Aufrufe erhalten.

[] call Nilia_fnc_Arsenal_Oeffnen;
