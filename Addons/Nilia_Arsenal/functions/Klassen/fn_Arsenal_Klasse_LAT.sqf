//
//	Author: [EuDef] Nilia
//
//	Description:
//		Script Assigns items to arsenal based on Rank for Class LAT
//
//
//	Parameter(s):
//                  0: Rank of Player
//
//	Returns:
//		Array/Text
//
//	Example:
//		[] call Nilia_fnc_Arsenal_Klasse_LAT
//		[0] call Nilia_fnc_Arsenal_Klasse_LAT

params [["_unit", objNull, [objNull]], ["_rang", 0, [0]]];


// None
private _NoneKeine = "Klassen_Keine_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneLAT = "Klassen_LAT_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneStandard = "Klassen_Standard_None" call Nilia_fnc_Arsenal_Baustein;
private _none = _NoneKeine + _NoneStandard + _NoneLAT;
// Gefreiter
private _GefreiterKeine = "Klassen_Keine_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterLAT = "Klassen_LAT_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterStandard = "Klassen_Standard_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterAssault = "Klassen_Attire_Assault" call Nilia_fnc_Arsenal_Baustein;
private _Gefreiter = _GefreiterKeine + _GefreiterLAT + _GefreiterStandard + _GefreiterAssault + _none;
// Obergefreiter
private _ObergefreiterKeine = "Klassen_Keine_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterLAT = "Klassen_LAT_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterStandard = "Klassen_Standard_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterFieldPack = "Klassen_Attire_FieldPack" call Nilia_fnc_Arsenal_Baustein;
private _Obergefreiter = _ObergefreiterKeine + _ObergefreiterLAT + _ObergefreiterStandard + _ObergefreiterFieldPack + _Gefreiter;
// Hauptgefreiter
private _HauptgefreiterKeine = "Klassen_Keine_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterLAT = "Klassen_LAT_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterStandard = "Klassen_Standard_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterCiv = "Klassen_Attire_Civ" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterTacticalPack = "Klassen_Attire_TacticalPack" call Nilia_fnc_Arsenal_Baustein;
private _Hauptgefreiter = _HauptgefreiterKeine + _HauptgefreiterLAT + _HauptgefreiterStandard + _HauptgefreiterCiv + _HauptgefreiterTacticalPack + _Obergefreiter;
// Stabsgefreiter
private _StabsgefreiterKeine = "Klassen_Keine_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterLAT = "Klassen_LAT_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterStandard = "Klassen_Standard_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterViperL = "Klassen_Attire_ViperL" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterKitbag = "Klassen_Attire_Kitbag" call Nilia_fnc_Arsenal_Baustein;
private _Stabsgefreiter = _StabsgefreiterKeine + _StabsgefreiterLAT + _StabsgefreiterStandard + _StabsgefreiterViperL + _StabsgefreiterKitbag + _Hauptgefreiter;
// Oberstabsgefreiter
private _OberstabsgefreiterKeine = "Klassen_Keine_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterLAT = "Klassen_LAT_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterStandard = "Klassen_Standard_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterViper = "Klassen_Attire_Viper" call Nilia_fnc_Arsenal_Baustein;
private _Oberstabsgefreiter = _OberstabsgefreiterKeine + _OberstabsgefreiterLAT + _OberstabsgefreiterStandard + _OberstabsgefreiterViper + _Stabsgefreiter;
// Korporal
private _KorporalKeine = "Klassen_Keine_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalLAT = "Klassen_LAT_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalStandard = "Klassen_Standard_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalTortilia = "Klassen_Attire_Tortilia" call Nilia_fnc_Arsenal_Baustein;
private _KorporalPredator = "Klassen_Attire_Predator" call Nilia_fnc_Arsenal_Baustein;
private _Korporal = _KorporalKeine + _KorporalLAT + _KorporalStandard + _KorporalTortilia + _KorporalPredator + _Oberstabsgefreiter;
// Stabskorporal
private _StabskorporalKeine = "Klassen_Keine_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalLAT = "Klassen_LAT_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalStandard = "Klassen_Standard_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalUAV = "Klassen_Attire_UAV" call Nilia_fnc_Arsenal_Baustein;
private _Stabskorporal = _StabskorporalKeine + _StabskorporalLAT + _StabskorporalStandard + _StabskorporalUAV + _Korporal;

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