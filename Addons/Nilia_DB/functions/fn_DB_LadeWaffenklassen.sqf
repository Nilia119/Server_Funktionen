//
//	Author: [EuDef]Nilia | Portal-Anbindung
//
//	Description:
//		Lädt beim Missionsstart die Waffenklassen-Tabellen (Portal › Adminpanel › Missionen › Arsenal) aus der Arma-DB
//		und verteilt sie als Nilia_DB_ArsenalPaare = [[Waffenklasse, [[Stufe, [Items]], ...]], ...] (Stufe 0 bis 7,
//		je nur die Einträge genau dieser Stufe; zusammengezählt wird wie bisher in den Klassen-Funktionen) an alle
//		Clients, auch an später verbundene. Dort wird daraus die HashMap Nilia_DB_Arsenal.
//		Fehlt eine Tabelle oder schlägt die Abfrage fehl, fehlt sie in der HashMap und die Stufen-Dateien
//		liefern ihre eingebaute Liste (Rückfall wie ohne Datenbank).
//		Zeilen mit __nc_deleted = 1 oder ohne Klassenname werden übersprungen.
//		Nur auf dem Server, im geplanten Umfeld (spawn).
//		Beim Zurücksetzen an der Loadout-Fahne (Nilia_fnc_DB_ArsenalAnfrage) wird neu geladen, ohne an alle zu
//		verteilen: Der anfragende Spieler bekommt die Daten mit der Antwort, die anderen behalten ihren Stand,
//		das volle Arsenal behält den Stand vom Missionsstart.
//
//	Parameter(s):
//		0: BOOL - an alle Clients verteilen (Standard true, Missionsstart)
//
//	Returns:
//		ARRAY - [geladen (BOOL), Paare]
//
//	Example:
//		[] spawn Nilia_fnc_DB_LadeWaffenklassen;
//		private _res = [false] call Nilia_fnc_DB_LadeWaffenklassen;
//
params [["_verteilen", true, [true]]];

if (!isServer) exitWith { [false, []] };

private _prefix = Nilia_DB_Prefix;
private _gesamt = 0;
private _fehler = [];
private _paare = [];

// Waffenklasse im Script und Tabelle in der DB (Arsenal_<Tabelle>), Liste in Nilia_fnc_DB_Config
{
	_x params ["_pool", "_tabelle"];
	private _sql = format [
		"SELECT Klassenname, Stufe FROM %1Arsenal_%2 WHERE COALESCE(__nc_deleted, 0) = 0 AND COALESCE(Klassenname, '') <> ''",
		_prefix, _tabelle
	];
	private _res = [_sql] call Nilia_fnc_DB_Query;
	if (_res select 0) then {
		private _stufen = [[], [], [], [], [], [], [], []];
		{
			_x params [["_klassenname", ""], ["_stufe", 0]];
			if (_stufe isEqualType "") then { _stufe = parseNumber _stufe; };
			if (_klassenname isEqualType "" && { _klassenname != "" }) then {
				_stufe = ((floor _stufe) max 0) min 7;
				(_stufen select _stufe) pushBackUnique _klassenname;
			};
		} forEach (_res select 1);

		private _stufenPaare = [];
		{ _stufenPaare pushBack [_forEachIndex, _x]; } forEach _stufen;
		_paare pushBack [_pool, _stufenPaare];
		_gesamt = _gesamt + count (_res select 1);
	} else {
		_fehler pushBack _tabelle;
	};
} forEach Nilia_DB_Waffenklassen; // zentral in fn_DB_Config.sqf

if (_verteilen) then {
	// Ein Paket für alle Clients; dort wird daraus die HashMap Nilia_DB_Arsenal (Nilia_fnc_Arsenal_DBArsenal)
	missionNamespace setVariable ["Nilia_DB_ArsenalPaare", _paare, true];
	if (hasInterface) then { [_paare] call Nilia_fnc_Arsenal_DBArsenal; }; // Host: publicVariable-EH greift lokal nicht
	missionNamespace setVariable ["Nilia_DB_WaffenklassenStand", [_gesamt, _fehler], true];
	// Volles Arsenal (Nilia_fnc_Arsenal_Voll): alle DB-Items als eine Liste, einmal pro Mission (Cache)
	private _voll = [];
	{ { _voll append (_x param [1, []]); } forEach (_x param [1, []]); } forEach _paare;
	missionNamespace setVariable ["Nilia_Arsenal_VollDBItems", _voll arrayIntersect _voll, true];
} else {
	// Nur auf dem Server aktualisieren; der Anfragende bekommt die Paare mit der Antwort.
	// Das volle Arsenal bleibt bis zum Missionsneustart beim Stand vom Missionsstart (initBox nur einmal)
	missionNamespace setVariable ["Nilia_DB_ArsenalPaare", _paare];
};
if (_fehler isEqualTo []) then {
	diag_log format ["[Paul] Waffenklassen aus der Datenbank geladen: %1 Einträge.", _gesamt];
} else {
	diag_log format ["[Paul] Waffenklassen aus der Datenbank: %1 Einträge, nicht geladen (eingebaute Liste gilt): %2", _gesamt, _fehler];
};

[_fehler isEqualTo [] || { _paare isNotEqualTo [] }, _paare]
