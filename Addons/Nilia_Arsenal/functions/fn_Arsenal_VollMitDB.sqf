//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Server: Ergänzt das volle Arsenal (Nilia_fnc_Arsenal_Voll) um alle Items aus den DB-Waffenklassen
//		(alle Waffenklassen, alle Stufen). Die Box selbst wird nicht angefasst: es werden nur gezielt
//		neue DB-Items hinzugefügt und aus der DB gelöschte Items als Liste entfernt.
//		Spieler-Items kommen hier bewusst nicht hinein, die gibt es nur im persönlichen Arsenal.
//		Aufruf aus Nilia_fnc_Arsenal_Voll (merkt sich die Box) und aus Nilia_fnc_DB_LadeWaffenklassen
//		(Missionsstart und Zurücksetzen an der Loadout-Fahne, alle gemerkten Boxen).
//
//	Parameter(s):
//		0: OBJECT - Arsenal-Objekt, objNull = alle gemerkten Boxen
//
//	Returns:
//		nichts
//
//	Example:
//		[_obj] call Nilia_fnc_Arsenal_VollMitDB;
//		[objNull] call Nilia_fnc_Arsenal_VollMitDB;
//
params [["_obj", objNull, [objNull]]];

if (!isServer) exitWith {};

// Gemerkte Boxen: [[Objekt, zuletzt eingetragene DB-Items], ...]
if (isNil "Nilia_Arsenal_VollBoxen") then { Nilia_Arsenal_VollBoxen = []; };
if (!isNull _obj && { (Nilia_Arsenal_VollBoxen findIf { (_x select 0) isEqualTo _obj }) < 0 }) then {
	Nilia_Arsenal_VollBoxen pushBack [_obj, []];
};
Nilia_Arsenal_VollBoxen = Nilia_Arsenal_VollBoxen select { !isNull (_x select 0) };

private _paare = missionNamespace getVariable ["Nilia_DB_ArsenalPaare", []];
if (_paare isEqualTo []) exitWith {};

private _dbItems = [];
{
	{ _dbItems append (_x param [1, []]); } forEach (_x param [1, []]);
} forEach _paare;
_dbItems = _dbItems arrayIntersect _dbItems;

private _ziele = [Nilia_Arsenal_VollBoxen, Nilia_Arsenal_VollBoxen select { (_x select 0) isEqualTo _obj }] select !(isNull _obj);
{
	_x params ["_box", "_alt"];
	private _weg = _alt - _dbItems;
	private _neu = _dbItems - _alt;
	if (_weg isNotEqualTo []) then { [_box, _weg, true] call ace_arsenal_fnc_removeVirtualItems; };
	if (_neu isNotEqualTo []) then { [_box, _neu, true] call ace_arsenal_fnc_addVirtualItems; };
	_x set [1, +_dbItems];
} forEach _ziele;
diag_log format ["[Paul] Volles Arsenal ergänzt: %1 DB-Items, %2 Boxen.", count _dbItems, count _ziele];
