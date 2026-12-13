//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Client: Baut das persönliche Arsenal aus den Bausteinen (keine Server-Anfrage) und legt es in
//		Nilia_Arsenal_Cache ab. Schlüssel ist Nilia_Klasse: Passt er zum Cache, wird nichts neu berechnet.
//		Gebaut wird beim allerersten Loadout (Nilia_fnc_Arsenal_setGlobalRang), beim Öffnen nur, wenn sich
//		Nilia_Klasse geändert hat, und bei "Arsenal neu laden" an der Loadout-Fahne (erzwungen).
//
//	Parameter(s):
//		0: BOOL - neu bauen, auch wenn der Schlüssel passt (Standard false)
//
//	Returns:
//		HASHMAP - der Cache: klasse, rang, items, einheit
//
//	Example:
//		[] call Nilia_fnc_Arsenal_Bauen;
//		[true] call Nilia_fnc_Arsenal_Bauen;
//
params [["_erzwingen", false, [false]]];

if (!hasInterface) exitWith { createHashMap };
private _unit = player;
if (isNull _unit) exitWith { createHashMap };

if !(missionNamespace getVariable ["Nilia_Arsenal_BausteineFertig", false]) then {
	[] call Nilia_fnc_Arsenal_Bausteine;
};

private _klasse = _unit getVariable ["Nilia_Klasse", ""];
private _cache = missionNamespace getVariable ["Nilia_Arsenal_Cache", createHashMap];
if (!_erzwingen && { (_cache getOrDefault ["klasse", "-"]) isEqualTo _klasse }) exitWith { _cache };

// Rang aus dem zuletzt geladenen DB-Stand, außer er wurde an der Debug-Fahne von Hand gesetzt
// (ohne DB: Rang aus dem Namen bleibt)
private _dbRang = [] call Nilia_fnc_Arsenal_RangAusDB;
if (_dbRang >= 0 && { !(_unit getVariable ["Nilia_Rang_Debug", false]) }) then {
	_unit setVariable ["Nilia_Rang", _dbRang];
};
private _rang = _unit getVariable ["Nilia_Rang", 0];

// Spieler-Items aus dem zuletzt geladenen DB-Stand (Join oder "Arsenal neu laden")
(missionNamespace getVariable ["Nilia_DB_SpielerItems", [false, []]]) params [["_itemsOk", false], ["_zeilen", []]];
[_unit, _itemsOk, _zeilen] call Nilia_fnc_Arsenal_Playeritems;
[_unit] call Nilia_fnc_Arsenal_RangundKlasse;

// Zusammenführen ohne Duplikate
private _menge = createHashMap;
{
	_menge set [_x, true];
} forEach (
	(_unit getVariable ["Nilia_SpielerItems", []]) +
	(_unit getVariable ["Nilia_RangKlassenItems", []]) +
	(missionNamespace getVariable ["Nilia_AB_Basis", []]) +
	["itemWatch"]
);
private _items = keys _menge;

[_unit, true] call ace_arsenal_fnc_removeVirtualItems;
[_unit, _items] call ace_arsenal_fnc_addVirtualItems;

_cache = createHashMapFromArray [["klasse", _klasse], ["rang", _rang], ["items", _items], ["einheit", _unit]];
missionNamespace setVariable ["Nilia_Arsenal_Cache", _cache];

systemChat format ["Arsenal gebaut: Klasse %1, Rang %2, %3 Gegenstände.", _klasse, _rang, count _items];

_cache
