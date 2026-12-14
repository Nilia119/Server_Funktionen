//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Client: Öffnet das persönliche Arsenal mit dem gecachten Inhalt. Berechnet wird nur, wenn sich seit
//		dem letzten Bauen Nilia_Klasse geändert hat (lokal aus den Bausteinen, keine Datenbank-Anfrage). Nach einem Respawn bleibt der Inhalt
//		gleich, er wird nur dem neuen Spielerobjekt zugewiesen.
//
//	Parameter(s):
//		keine
//
//	Returns:
//		nichts
//
//	Example:
//		[] call Nilia_fnc_Arsenal_Oeffnen;
//
if (!hasInterface) exitWith {};
private _unit = player;
if (isNull _unit) exitWith {};

private _cache = [] call Nilia_fnc_Arsenal_Bauen;

if !((_cache getOrDefault ["einheit", objNull]) isEqualTo _unit) then {
	[_unit, true] call ace_arsenal_fnc_removeVirtualItems;
	[_unit, _cache getOrDefault ["items", []]] call ace_arsenal_fnc_addVirtualItems;
	_cache set ["einheit", _unit];
};

[_unit, _unit] call ace_arsenal_fnc_openBox;
