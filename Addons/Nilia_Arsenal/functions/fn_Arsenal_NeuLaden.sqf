//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Client, Mausrad-Aktion "Arsenal neu laden" an der Loadout-Fahne (Nilia_fnc_Loadout): holt Rang und
//		Spieler-Items frisch aus der Datenbank (Nilia_fnc_DB_ArsenalAnfrage), baut die HashMap der
//		DB-Waffenklassen (frisch vom Server gelesen) und alle Bausteine neu und baut das Arsenal neu.
//		Das ist neben dem Join der einzige Weg, wie Käufe im Punkteshop und Rang-Änderungen im Portal
//		ins Arsenal kommen.
//
//	Parameter(s):
//		keine
//
//	Returns:
//		nichts
//
//	Example:
//		[] call Nilia_fnc_Arsenal_NeuLaden;
//
if (!hasInterface) exitWith {};

// Spam-Schutz: gesperrt, bis der Ladevorgang fertig ist, mindestens aber 10 Sekunden.
// Nach 15 Sekunden gilt ein hängender Ladevorgang als erledigt.
if (diag_tickTime < (missionNamespace getVariable ["Nilia_Arsenal_LaedtBis", 0])) exitWith {
	systemChat "Arsenal wird gerade zurückgesetzt, bitte kurz warten …";
};
missionNamespace setVariable ["Nilia_Arsenal_LaedtBis", diag_tickTime + 15];
missionNamespace setVariable ["Nilia_Arsenal_FruehestensFrei", diag_tickTime + 10];

[] spawn {
	private _id = str diag_tickTime;
	missionNamespace setVariable ["Nilia_DB_ArsenalAntwort", []];
	[player, _id, true, true] remoteExec ["Nilia_fnc_DB_ArsenalAnfrage", 2];

	systemChat "Arsenal wird zurückgesetzt, Datenbank wird abgefragt …";
	private _bis = diag_tickTime + 14;
	waitUntil {
		uiSleep 0.1;
		((missionNamespace getVariable ["Nilia_DB_ArsenalAntwort", []]) param [0, ""]) isEqualTo _id || { diag_tickTime > _bis }
	};
	private _antwort = missionNamespace getVariable ["Nilia_DB_ArsenalAntwort", []];
	if ((_antwort param [0, ""]) isEqualTo _id) then {
		_antwort params ["", ["_rangOk", false], ["_rangZahl", 0], "", ["_itemsOk", false], ["_zeilen", []], ["_waffenOk", false], ["_paare", []]];
		private _waffenItems = 0;
		{ { _waffenItems = _waffenItems + count (_x param [1, []]); } forEach (_x param [1, []]); } forEach _paare;
		systemChat format ["Datenbank: Rang %1, eigene Items: %2, Waffenklassen: %3",
			[_rangZahl, "nicht lesbar"] select !_rangOk,
			[format ["%1 Einträge", count _zeilen], "nicht lesbar"] select !_itemsOk,
			[format ["%1 Tabellen, %2 Items", count _paare, _waffenItems], "nicht lesbar"] select !_waffenOk
		];
	} else {
		systemChat "Keine Antwort von der Datenbank: Arsenal wurde NICHT zurückgesetzt, bitte erneut versuchen.";
		missionNamespace setVariable ["Nilia_Arsenal_LaedtBis", missionNamespace getVariable ["Nilia_Arsenal_FruehestensFrei", 0]];
	};
	if !((_antwort param [0, ""]) isEqualTo _id) exitWith {};

	// Keine halben Sachen: nur zurücksetzen, wenn Rang, Spieler-Items und Waffenklassen gelesen wurden
	_antwort params ["", ["_rangOk", false], "", "", ["_itemsOk", false], "", ["_waffenOk", false]];
	if !(_rangOk && { _itemsOk } && { _waffenOk }) exitWith {
		systemChat "Datenbank nicht vollständig lesbar: Arsenal wurde NICHT zurückgesetzt, bitte erneut versuchen.";
		missionNamespace setVariable ["Nilia_Arsenal_LaedtBis", missionNamespace getVariable ["Nilia_Arsenal_FruehestensFrei", 0]];
	};

	// Rang neu synchronisieren: von Hand an der Debug-Fahne gesetzter Rang gilt nicht mehr
	player setVariable ["Nilia_Rang_Debug", nil];
	[player] call Nilia_fnc_Arsenal_setGlobalRang;

	// HashMap der DB-Waffenklassen und alle Bausteine neu bauen
	missionNamespace setVariable ["Nilia_Arsenal_BausteineFertig", false];
	if (!isNil "Nilia_DB_ArsenalPaare") then { [Nilia_DB_ArsenalPaare] call Nilia_fnc_Arsenal_DBArsenal; };
	[] call Nilia_fnc_Arsenal_Bausteine;
	[true] call Nilia_fnc_Arsenal_Bauen;

	missionNamespace setVariable ["Nilia_Arsenal_LaedtBis", missionNamespace getVariable ["Nilia_Arsenal_FruehestensFrei", 0]];
	systemChat "Arsenal neu geladen.";
};
