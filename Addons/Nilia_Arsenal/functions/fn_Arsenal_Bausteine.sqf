//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Client: Liest alle Bausteine des Arsenals einmal in Variablen ein:
//		  - jede Funktion der Kategorien Nilia_Arsenal_Rang_* (Stufen-Listen inkl. DB-Stand, Attire, Items)
//		    als Nilia_AB_<Name>
//		  - die Basis-Items (Content\*.hpp) als Nilia_AB_Basis
//		Läuft beim Missionsstart (Nilia_fnc_Arsenal_ClientInit) und bei "Arsenal neu laden" an der Fahne.
//		Danach rechnet Nilia_fnc_Arsenal_Bauen nur noch aus diesen Variablen.
//
//	Parameter(s):
//		keine
//
//	Returns:
//		NUMBER - Anzahl Bausteine
//
//	Example:
//		[] call Nilia_fnc_Arsenal_Bausteine;
//
if (!hasInterface) exitWith { 0 };

private _namen = [];
{
	if ((configName _x) find "Nilia_Arsenal_Rang_" == 0) then {
		{ _namen pushBackUnique (configName _x); } forEach ("true" configClasses _x);
	};
} forEach ("true" configClasses (configFile >> "CfgFunctions" >> "Nilia_Arsenal_Functions"));

// Alten Stand verwerfen und neu einlesen
{ missionNamespace setVariable ["Nilia_AB_" + _x, nil]; } forEach _namen;
{ _x call Nilia_fnc_Arsenal_Baustein; } forEach _namen;

// Basis-Items (setzt Nilia_AllgemeineItems am Spieler, wir merken uns die Liste)
private _unit = player;
if (!isNull _unit) then {
	[_unit] call Nilia_fnc_Arsenal_Basis_Compiled;
	missionNamespace setVariable ["Nilia_AB_Basis", +(_unit getVariable ["Nilia_AllgemeineItems", []])];
};

missionNamespace setVariable ["Nilia_Arsenal_BausteineFertig", true];
diag_log format ["[Paul] Arsenal: %1 Bausteine eingelesen.", count _namen];

count _namen
