//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Client: Baut aus den vom Server verteilten Waffenklassen (Nilia_DB_ArsenalPaare, siehe
//		Nilia_fnc_DB_LadeWaffenklassen) die HashMap Nilia_DB_Arsenal: Waffenklasse -> HashMap Stufe -> [Items].
//		Verteilt wird als Array von Paaren, die HashMap entsteht erst auf dem Client.
//		Kommen die Daten an, nachdem die Bausteine schon gebaut sind (nur beim Missionsstart möglich),
//		werden Bausteine und Arsenal einmal neu gebaut.
//
//	Parameter(s):
//		0: ARRAY - [[Waffenklasse, [[Stufe, [Items]], ...]], ...]
//
//	Returns:
//		nichts
//
//	Example:
//		[Nilia_DB_ArsenalPaare] call Nilia_fnc_Arsenal_DBArsenal;
//
params [["_paare", [], [[]]]];

if (!hasInterface) exitWith {};

private _db = createHashMapFromArray (_paare apply {
	_x params [["_waffenklasse", ""], ["_stufen", []]];
	[_waffenklasse, createHashMapFromArray _stufen]
});
missionNamespace setVariable ["Nilia_DB_Arsenal", _db];
diag_log format ["[Paul] Arsenal: %1 Waffenklassen aus der Datenbank übernommen.", count _db];

if (missionNamespace getVariable ["Nilia_Arsenal_BausteineFertig", false]) then {
	[] call Nilia_fnc_Arsenal_Bausteine;
	missionNamespace setVariable ["Nilia_Arsenal_Cache", nil];
	if (!isNull player && { (player getVariable ["Nilia_Klasse", ""]) != "" }) then {
		[true] call Nilia_fnc_Arsenal_Bauen;
	};
};
