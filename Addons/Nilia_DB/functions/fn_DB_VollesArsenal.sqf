//
//	Author: [EuDef]Nilia | Portal-Anbindung
//
//	Description:
//		Fragt einmalig alle Items und Waffen aus allen Waffenklassen-Tabellen ab (alle Stufen) für das volle
//		Arsenal (Nilia_fnc_Arsenal_Voll). Keine Spieler-Items, keine globalen Variablen, kein Aktualisieren.
//		Nur auf dem Server, im geplanten Umfeld (spawn). Ohne Datenbankverbindung leere Liste.
//
//	Parameter(s):
//		keine
//
//	Returns:
//		ARRAY - Klassennamen (ohne Doppelte)
//
//	Example:
//		private _dbItems = [] call Nilia_fnc_DB_VollesArsenal;
//
if (!isServer) exitWith { [] };
if !(missionNamespace getVariable ["Nilia_DB_Bereit", false]) exitWith { [] };

private _items = [];
{
	_x params ["_pool", "_tabelle"];
	private _sql = format [
		"SELECT Klassenname FROM %1Arsenal_%2 WHERE COALESCE(__nc_deleted, 0) = 0 AND COALESCE(Klassenname, '') <> ''",
		Nilia_DB_Prefix, _tabelle
	];
	private _res = [_sql] call Nilia_fnc_DB_Query;
	if (_res select 0) then {
		{
			private _klassenname = _x param [0, ""];
			if (_klassenname isEqualType "" && { _klassenname != "" }) then { _items pushBack _klassenname; };
		} forEach (_res select 1);
	} else {
		diag_log format ["[Paul] Volles Arsenal: Tabelle %1Arsenal_%2 nicht geladen: %3", Nilia_DB_Prefix, _tabelle, _res select 1];
	};
} forEach Nilia_DB_Waffenklassen; // zentral in fn_DB_Config.sqf

_items arrayIntersect _items
