//
//	Author: [EuDef]Nilia | Portal-Anbindung
//
//	Description:
//		Server: Liest zur SteamID des Spielers Rang_Zahl (Nutzertabelle) und, wenn gewünscht, seine Spieler-Items
//		(Arsenal_Spieler, auch die Käufe aus dem Punkteshop) und schickt beides an den anfragenden Client
//		(Nilia_fnc_DB_ArsenalAntwort). Gefiltert wird auf dem Client, weil nur er die Waffenklasse der Rolle kennt.
//		Wird per remoteExec vom Client aufgerufen: beim Start (nur Rang) und bei jedem Öffnen des Arsenals.
//
//	Parameter(s):
//		0: OBJECT - Spieler
//		1: STRING - Kennung der Anfrage, kommt mit der Antwort zurück
//		2: BOOL   - auch Spieler-Items lesen (Standard true)
//		3: BOOL   - auch die Waffenklassen-Tabellen neu lesen (Standard false)
//
//	Returns:
//		nichts
//
//	Example:
//		[player, "123", true] remoteExec ["Nilia_fnc_DB_ArsenalAnfrage", 2];
//
params [["_unit", objNull, [objNull]], ["_id", "", [""]], ["_mitItems", true, [true]], ["_mitWaffenklassen", false, [false]]];

if (!isServer) exitWith {};
if (isNull _unit) exitWith {};

// Antwort nur an den, der gefragt hat, und nur für den eigenen Spieler
private _ziel = remoteExecutedOwner;
if (_ziel isEqualTo 0) then { _ziel = clientOwner; };
if (isMultiplayer && { remoteExecutedOwner != 0 } && { owner _unit != remoteExecutedOwner }) exitWith {
	diag_log format ["[Paul] Arsenal-Anfrage für fremden Spieler abgelehnt (Client %1).", remoteExecutedOwner];
};

private _uid = getPlayerUID _unit;
private _rangOk = false;
private _rangZahl = 0;
private _rangGesetzt = false;
private _itemsOk = false;
private _zeilen = [];
private _waffenOk = false;
private _paare = [];

// SteamID64 (bzw. _SP_PLAYER_ im Editor) kommt direkt in die Abfrage, daher nur Buchstaben, Ziffern und _
if ((_uid regexMatch "^[A-Za-z0-9_]{1,40}$") && { missionNamespace getVariable ["Nilia_DB_Bereit", false] }) then {
	private _prefix = Nilia_DB_Prefix;

	// Rang: keine Zeile = 0. „Gesetzt“ heißt: das Portal hat einen Rang geschrieben oder Rang_Zahl ist nicht 0.
	private _rang = [format [
		"SELECT Rang_Zahl, IF(Rang IS NOT NULL OR Rang_Zahl > 0, 1, 0) FROM %1Nutzer WHERE SteamID = '%2' LIMIT 1",
		_prefix, _uid
	]] call Nilia_fnc_DB_Query;
	if (_rang select 0) then {
		_rangOk = true;
		private _zeile = (_rang select 1) param [0, []];
		if !(_zeile isEqualTo []) then {
			_zeile params [["_zahl", 0], ["_gesetzt", 0]];
			if (_zahl isEqualType "") then { _zahl = parseNumber _zahl; };
			if (_gesetzt isEqualType "") then { _gesetzt = parseNumber _gesetzt; };
			_rangZahl = (floor _zahl) max 0;
			_rangGesetzt = _gesetzt isEqualTo 1;
		};
	};

	// Spieler-Items. extDB3 (TEXT2) setzt nur bei VARCHAR-Werten Anführungszeichen, TEXT-Spalten wie
	// Nur_/Ausser_Waffenklassen kamen ohne an, parseSimpleArray brach dort ab und alle folgenden Zeilen fehlten.
	// Daher alle Textspalten als VARCHAR lesen (CAST AS CHAR(255)), Listen mit ; statt ,.
	// Abgelaufene Zeilen (Gueltig_bis) werden übersprungen.
	if (_mitItems) then {
		private _items = [format [
			"SELECT CAST(Klassenname AS CHAR(255)), COALESCE(Alle, 0), CAST(REPLACE(COALESCE(Nur_Waffenklassen, ''), ',', ';') AS CHAR(255)), CAST(REPLACE(COALESCE(Ausser_Waffenklassen, ''), ',', ';') AS CHAR(255)), COALESCE(Immer_erlaubt, 0) FROM %1Arsenal_Spieler WHERE SteamID = '%2' AND COALESCE(__nc_deleted, 0) = 0 AND COALESCE(Klassenname, '') <> '' AND (Gueltig_bis IS NULL OR Gueltig_bis > NOW())",
			_prefix, _uid
		]] call Nilia_fnc_DB_Query;
		if (_items select 0) then {
			_itemsOk = true;
			_zeilen = _items select 1;
		};
		diag_log format ["[Paul] Arsenal-Anfrage %1 (%2): Rang %3, Spieler-Items gelesen %4, %5 Zeilen.", _uid, _id, _rangZahl, _itemsOk, count _zeilen];
	};
};

// Waffenklassen-Tabellen neu lesen (nur beim Zurücksetzen an der Loadout-Fahne)
if (_mitWaffenklassen && { missionNamespace getVariable ["Nilia_DB_Bereit", false] }) then {
	([false] call Nilia_fnc_DB_LadeWaffenklassen) params ["_ok", "_neuePaare"];
	_waffenOk = _ok;
	_paare = _neuePaare;
};

[_id, _rangOk, _rangZahl, _rangGesetzt, _itemsOk, _zeilen, _waffenOk, _paare] remoteExec ["Nilia_fnc_DB_ArsenalAntwort", _ziel];
