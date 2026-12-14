//
//	Author: [EuDef] Nilia | Arsenal-Cache
//
//	Description:
//		Liefert einen Baustein des Arsenals (Stufen-, Attire- oder Items-Liste) aus seiner Variable
//		Nilia_AB_<Name>. Ist sie noch leer, wird die Funktion Nilia_fnc_<Name> einmal aufgerufen und
//		das Ergebnis gespeichert. Neu eingelesen wird nur über Nilia_fnc_Arsenal_Bausteine.
//
//	Parameter(s):
//		0: STRING - Name ohne Präfix, z. B. "Klassen_Standard_Gefreiter"
//
//	Returns:
//		ARRAY - Kopie der Liste
//
//	Example:
//		"Klassen_Attire_Assault" call Nilia_fnc_Arsenal_Baustein;
//
params [["_name", "", [""]]];

private _variable = "Nilia_AB_" + _name;
private _wert = missionNamespace getVariable _variable;

if (isNil "_wert") then {
	private _fnc = missionNamespace getVariable ["Nilia_fnc_" + _name, {[]}];
	_wert = [] call _fnc;
	if (isNil "_wert" || { !(_wert isEqualType []) }) then { _wert = []; };
	missionNamespace setVariable [_variable, _wert];
};

+_wert
