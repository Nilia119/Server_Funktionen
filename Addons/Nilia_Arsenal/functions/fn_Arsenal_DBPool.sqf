//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Liefert die Items einer Waffenklasse und Stufe aus der HashMap Nilia_DB_Arsenal
//		(Waffenklasse -> Stufe -> [Items], gebaut von Nilia_fnc_Arsenal_DBArsenal).
//		Gibt es die Waffenklasse dort nicht (keine Datenbank, Tabelle fehlt), gilt die eingebaute Liste.
//
//	Parameter(s):
//		0: STRING - Waffenklasse (z. B. "Standard", "Keine")
//		1: NUMBER - Stufe 0 bis 7
//		2: ARRAY  - eingebaute Liste (Rückfall)
//
//	Returns:
//		ARRAY - Klassennamen
//
//	Example:
//		["Standard", 1, ["hlc_rifle_416D10"]] call Nilia_fnc_Arsenal_DBPool;
//
params [["_waffenklasse", "", [""]], ["_stufe", 0, [0]], ["_rueckfall", [], [[]]]];

private _db = missionNamespace getVariable ["Nilia_DB_Arsenal", createHashMap];
if !(_waffenklasse in _db) exitWith { _rueckfall };

+((_db get _waffenklasse) getOrDefault [_stufe, []])
