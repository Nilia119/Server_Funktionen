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
private _NoneKeine = "Klasse_Keine_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneLAT = "Klasse_LAT_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneStandard = "Klasse_Standard_None" call Nilia_fnc_Arsenal_Baustein;
private _none = _NoneKeine + _NoneStandard + _NoneLAT;
// Gefreiter
private _GefreiterKeine = "Klasse_Keine_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterLAT = "Klasse_LAT_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterStandard = "Klasse_Standard_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterAssault = "Klasse_Attire_Assault" call Nilia_fnc_Arsenal_Baustein;
private _Gefreiter = _GefreiterKeine + _GefreiterLAT + _GefreiterStandard + _GefreiterAssault + _none;
// Obergefreiter
private _ObergefreiterKeine = "Klasse_Keine_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterLAT = "Klasse_LAT_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterStandard = "Klasse_Standard_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterFieldPack = "Klasse_Attire_FieldPack" call Nilia_fnc_Arsenal_Baustein;
private _Obergefreiter = _ObergefreiterKeine + _ObergefreiterLAT + _ObergefreiterStandard + _ObergefreiterFieldPack + _Gefreiter;
// Hauptgefreiter
private _HauptgefreiterKeine = "Klasse_Keine_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterLAT = "Klasse_LAT_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterStandard = "Klasse_Standard_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterCiv = "Klasse_Attire_Civ" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterTacticalPack = "Klasse_Attire_TacticalPack" call Nilia_fnc_Arsenal_Baustein;
private _Hauptgefreiter = _HauptgefreiterKeine + _HauptgefreiterLAT + _HauptgefreiterStandard + _HauptgefreiterCiv + _HauptgefreiterTacticalPack + _Obergefreiter;
// Stabsgefreiter
private _StabsgefreiterKeine = "Klasse_Keine_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterLAT = "Klasse_LAT_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterStandard = "Klasse_Standard_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterViperL = "Klasse_Attire_ViperL" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterKitbag = "Klasse_Attire_Kitbag" call Nilia_fnc_Arsenal_Baustein;
private _Stabsgefreiter = _StabsgefreiterKeine + _StabsgefreiterLAT + _StabsgefreiterStandard + _StabsgefreiterViperL + _StabsgefreiterKitbag + _Hauptgefreiter;
// Oberstabsgefreiter
private _OberstabsgefreiterKeine = "Klasse_Keine_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterLAT = "Klasse_LAT_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterStandard = "Klasse_Standard_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterViper = "Klasse_Attire_Viper" call Nilia_fnc_Arsenal_Baustein;
private _Oberstabsgefreiter = _OberstabsgefreiterKeine + _OberstabsgefreiterLAT + _OberstabsgefreiterStandard + _OberstabsgefreiterViper + _Stabsgefreiter;
// Korporal
private _KorporalKeine = "Klasse_Keine_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalLAT = "Klasse_LAT_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalStandard = "Klasse_Standard_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalTortilia = "Klasse_Attire_Tortilia" call Nilia_fnc_Arsenal_Baustein;
private _KorporalPredator = "Klasse_Attire_Predator" call Nilia_fnc_Arsenal_Baustein;
private _Korporal = _KorporalKeine + _KorporalLAT + _KorporalStandard + _KorporalTortilia + _KorporalPredator + _Oberstabsgefreiter;
// Stabskorporal
private _StabskorporalKeine = "Klasse_Keine_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalLAT = "Klasse_LAT_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalStandard = "Klasse_Standard_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalUAV = "Klasse_Attire_UAV" call Nilia_fnc_Arsenal_Baustein;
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