//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Server: Ergänzt die vollen Arsenale (Nilia_fnc_Arsenal, Nilia_fnc_Arsenal_Voll) um alle Items aus den
//		DB-Waffenklassen (alle Waffenklassen, alle Stufen). Spieler-Items kommen hier bewusst nicht hinein,
//		die gibt es nur im persönlichen Arsenal.
//		Aufruf aus dem Arsenal-Objekt (merkt sich die Box) und aus Nilia_fnc_DB_LadeWaffenklassen (alle Boxen),
//		je nachdem, was zuerst fertig ist.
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

if (isNil "Nilia_Arsenal_VollBoxen") then { Nilia_Arsenal_VollBoxen = []; };
if (!isNull _obj) then { Nilia_Arsenal_VollBoxen pushBackUnique _obj; };

private _paare = missionNamespace getVariable ["Nilia_DB_ArsenalPaare", []];
if (_paare isEqualTo []) exitWith {};

private _items = [];
{
	{ _items append (_x param [1, []]); } forEach (_x param [1, []]);
} forEach _paare;
_items = _items arrayIntersect _items;

private _ziele = [Nilia_Arsenal_VollBoxen, [_obj]] select !(isNull _obj);
{
	if (!isNull _x) then { [_x, _items, true] call ace_arsenal_fnc_addVirtualItems; };
} forEach _ziele;
diag_log format ["[Paul] Volles Arsenal um %1 Items aus der Datenbank ergänzt (%2 Boxen).", count _items, count _ziele];
