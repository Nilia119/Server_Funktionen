//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Client (postInit): Übernimmt die Waffenklassen aus der Datenbank als HashMap und liest die
//		Bausteine des Arsenals einmal ein. Das Arsenal selbst wird erst beim Laden eines Loadouts gebaut.
//
//	Parameter(s):
//		keine
//
//	Returns:
//		nichts
//
if (!hasInterface) exitWith {};

// Waffenklassen, die der Server nach diesem Zeitpunkt verteilt
"Nilia_DB_ArsenalPaare" addPublicVariableEventHandler {
	[_this select 1] call Nilia_fnc_Arsenal_DBArsenal;
};

[] spawn {
	// warten, bis der Spieler da ist und init.sqf seine Nilia_MNS_*-Variablen gesetzt hat
	waitUntil { uiSleep 1; !isNull player && { time > 1 } };

	// schon vorhandener Stand (JIP oder schneller Server)
	if (!isNil "Nilia_DB_ArsenalPaare" && { isNil "Nilia_DB_Arsenal" }) then {
		[Nilia_DB_ArsenalPaare] call Nilia_fnc_Arsenal_DBArsenal;
	};

	if !(missionNamespace getVariable ["Nilia_Arsenal_BausteineFertig", false]) then {
		[] call Nilia_fnc_Arsenal_Bausteine;
	};
};
