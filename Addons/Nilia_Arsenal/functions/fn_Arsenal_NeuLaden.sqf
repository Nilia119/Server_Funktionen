//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Client, Aktion "Arsenal neu laden" an der Fahne: holt Rang und Spieler-Items frisch aus der Datenbank
//		(Nilia_fnc_DB_ArsenalAnfrage), liest alle Bausteine neu ein und baut das Arsenal neu.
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

// Doppelklick abfangen; nach 15 Sekunden gilt ein hängender Ladevorgang als erledigt
if (diag_tickTime < (missionNamespace getVariable ["Nilia_Arsenal_LaedtBis", 0])) exitWith {
	systemChat "Arsenal wird gerade neu geladen …";
};
missionNamespace setVariable ["Nilia_Arsenal_LaedtBis", diag_tickTime + 15];

[] spawn {
	private _id = str diag_tickTime;
	missionNamespace setVariable ["Nilia_DB_ArsenalAntwort", []];
	[player, _id, true] remoteExec ["Nilia_fnc_DB_ArsenalAnfrage", 2];

	private _bis = diag_tickTime + 5;
	waitUntil {
		uiSleep 0.1;
		((missionNamespace getVariable ["Nilia_DB_ArsenalAntwort", []]) param [0, ""]) isEqualTo _id || { diag_tickTime > _bis }
	};
	if !(((missionNamespace getVariable ["Nilia_DB_ArsenalAntwort", []]) param [0, ""]) isEqualTo _id) then {
		systemChat "Keine Antwort von der Datenbank: Rang und eigene Items bleiben auf dem letzten Stand.";
	};

	[] call Nilia_fnc_Arsenal_Bausteine;
	[true] call Nilia_fnc_Arsenal_Bauen;

	missionNamespace setVariable ["Nilia_Arsenal_LaedtBis", 0];
	systemChat "Arsenal neu geladen.";
};
