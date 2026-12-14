//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Server: Baut die vollen Arsenale (Nilia_fnc_Arsenal, Nilia_fnc_Arsenal_Voll) komplett neu auf:
//		Grundbestand aus den Content-Dateien plus alle Items aus den DB-Waffenklassen (alle Waffenklassen,
//		alle Stufen). Vorher werden alle Items der Box entfernt, aus der DB gelöschte Items verschwinden also.
//		Spieler-Items kommen hier bewusst nicht hinein, die gibt es nur im persönlichen Arsenal.
//		Aufruf aus dem Arsenal-Objekt (merkt sich Box und Grundbestand) und aus Nilia_fnc_DB_LadeWaffenklassen
//		(Missionsstart und Zurücksetzen an der Loadout-Fahne, alle Boxen).
//
//	Parameter(s):
//		0: OBJECT - Arsenal-Objekt, objNull = alle gemerkten Boxen
//		1: ARRAY  - Grundbestand der Box (nur beim Aufruf aus dem Arsenal-Objekt)
//
//	Returns:
//		nichts
//
//	Example:
//		[_obj, _basis] call Nilia_fnc_Arsenal_VollMitDB;
//		[objNull] call Nilia_fnc_Arsenal_VollMitDB;
//
params [["_obj", objNull, [objNull]], ["_basis", [], [[]]]];

if (!isServer) exitWith {};

// Gemerkte Boxen: [[Objekt, Grundbestand], ...]
if (isNil "Nilia_Arsenal_VollBoxen") then { Nilia_Arsenal_VollBoxen = []; };
if (!isNull _obj) then {
	private _i = Nilia_Arsenal_VollBoxen findIf { (_x select 0) isEqualTo _obj };
	if (_i < 0) then { Nilia_Arsenal_VollBoxen pushBack [_obj, _basis]; } else { (Nilia_Arsenal_VollBoxen select _i) set [1, _basis]; };
};
Nilia_Arsenal_VollBoxen = Nilia_Arsenal_VollBoxen select { !isNull (_x select 0) };

private _paare = missionNamespace getVariable ["Nilia_DB_ArsenalPaare", []];
if (_paare isEqualTo []) exitWith {};

private _dbItems = [];
{
	{ _dbItems append (_x param [1, []]); } forEach (_x param [1, []]);
} forEach _paare;

private _ziele = [Nilia_Arsenal_VollBoxen, Nilia_Arsenal_VollBoxen select { (_x select 0) isEqualTo _obj }] select !(isNull _obj);
{
	_x params ["_box", "_grund"];
	private _alle = _grund + _dbItems;
	_alle = _alle arrayIntersect _alle;
	[_box, true, true] call ace_arsenal_fnc_removeVirtualItems;
	[_box, _alle, true] call ace_arsenal_fnc_addVirtualItems;
} forEach _ziele;
diag_log format ["[Paul] Volles Arsenal neu gebaut: %1 DB-Items, %2 Boxen.", count _dbItems, count _ziele];
