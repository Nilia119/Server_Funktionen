//
//	Author: [EuDef] Nilia
//
//	Description:
//		Script Assigns items to arsenal based on Rank for Class PA
//
//
//	Parameter(s):
//                  0: Rank of Player
//
//	Returns:
//		Array/Text
//
//	Example:
//		[] call Nilia_fnc_Arsenal_Klasse_PA
//		[0] call Nilia_fnc_Arsenal_Klasse_PA

params [["_unit", objNull, [objNull]], ["_rang", 0, [0]]];


// None
private _NoneKeine = "Klassen_Keine_None" call Nilia_fnc_Arsenal_Baustein;
private _NonePA = "Klassen_PA_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneKompakt1 = "Klassen_Kompakt1_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneTortilia = "Klassen_Attire_Tortilia" call Nilia_fnc_Arsenal_Baustein;
private _NonePredator = "Klassen_Attire_Predator" call Nilia_fnc_Arsenal_Baustein;
private _none = _NoneKeine + _NonePA + _NoneKompakt1 + _NoneTortilia + _NonePredator;
// Gefreiter
private _GefreiterKeine = "Klassen_Keine_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterPA = "Klassen_PA_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterKompakt1 = "Klassen_Kompakt1_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Gefreiter = _GefreiterKeine + _GefreiterPA + _GefreiterKompakt1 + _none;
// Obergefreiter
private _ObergefreiterKeine = "Klassen_Keine_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterPA = "Klassen_PA_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterKompakt1 = "Klassen_Kompakt1_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Obergefreiter = _ObergefreiterKeine + _ObergefreiterPA + _ObergefreiterKompakt1 + _Gefreiter;
// Hauptgefreiter
private _HauptgefreiterKeine = "Klassen_Keine_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterPA = "Klassen_PA_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterKompakt1 = "Klassen_Kompakt1_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Hauptgefreiter = _HauptgefreiterKeine + _HauptgefreiterPA + _HauptgefreiterKompakt1 + _Obergefreiter;
// Stabsgefreiter
private _StabsgefreiterKeine = "Klassen_Keine_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterPA = "Klassen_PA_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterKompakt1 = "Klassen_Kompakt1_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Stabsgefreiter = _StabsgefreiterKeine + _StabsgefreiterPA + _StabsgefreiterKompakt1 + _Hauptgefreiter;
// Oberstabsgefreiter
private _OberstabsgefreiterKeine = "Klassen_Keine_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterPA = "Klassen_PA_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterKompakt1 = "Klassen_Kompakt1_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Oberstabsgefreiter = _OberstabsgefreiterKeine + _OberstabsgefreiterPA + _OberstabsgefreiterKompakt1 + _Stabsgefreiter;
// Korporal
private _KorporalKeine = "Klassen_Keine_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalPA = "Klassen_PA_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalKompakt1 = "Klassen_Kompakt1_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _Korporal = _KorporalKeine + _KorporalPA + _KorporalKompakt1 + _Oberstabsgefreiter;
// Stabskorporal
private _StabskorporalKeine = "Klassen_Keine_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalPA = "Klassen_PA_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalKompakt1 = "Klassen_Kompakt1_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _Stabskorporal = _StabskorporalKeine + _StabskorporalPA + _StabskorporalKompakt1 + _Korporal;

private _items = [];

switch (true) do {
    case (_rang == 0): { _items = _none; };
    case (_rang == 1): { _items = _Gefreiter; };
    case (_rang == 2): { _items = _Obergefreiter; };
    case (_rang == 3): { _items = _Hauptgefreiter; };
    case (_rang == 4): { _items = _Stabsgefreiter; };
    case (_rang == 5): { _items = _Oberstabsgefreiter; };
    case (_rang == 6): { _items = _Korporal; };
    case (_rang >= 7): { _items = _Stabskorporal; };
    default { _items = _none; };
};

//Debug
//systemChat format ["DEBUG: Unit = %1, Rang = %2", _unit, _rang];
//systemChat format ["Items (%1): %2", _rang, _items];


_unit setVariable ["Nilia_RangKlassenItems", _items];