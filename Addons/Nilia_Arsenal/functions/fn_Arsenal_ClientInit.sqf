//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Client (postInit): Übernimmt die Waffenklassen aus der Datenbank als HashMap. Bausteine und Arsenal
//		werden erst beim allerersten Laden eines Loadouts gebaut (Nilia_fnc_Arsenal_Bauen).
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
	// warten, bis der Spieler da ist
	waitUntil { uiSleep 1; !isNull player && { time > 1 } };

	// schon vorhandener Stand (JIP oder schneller Server)
	if (!isNil "Nilia_DB_ArsenalPaare" && { isNil "Nilia_DB_Arsenal" }) then {
		[Nilia_DB_ArsenalPaare] call Nilia_fnc_Arsenal_DBArsenal;
	};

};
