//
//	Author: [EuDef] Nilia
//
//	Description:
//		Script Assigns items to arsenal based on Rank for Class ULG
//
//
//	Parameter(s):
//                  0: Rank of Player
//
//	Returns:
//		Array/Text
//
//	Example:
//		[] call Nilia_fnc_Arsenal_Klasse_ULG
//		[0] call Nilia_fnc_Arsenal_Klasse_ULG

params [["_unit", objNull, [objNull]], ["_rang", 0, [0]]];


// None
private _NoneKeine = "Klasse_Keine_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneAttireAssault = "Klasse_Attire_Assault" call Nilia_fnc_Arsenal_Baustein;
private _NoneULG = "Klasse_ULG_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneRF = "Klasse_Items_StvGrpFhr" call Nilia_fnc_Arsenal_Baustein;
private _none = _NoneKeine + _NoneAttireAssault + _NoneULG + _NoneRF;
// Gefreiter
private _GefreiterKeine = "Klasse_Keine_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterULG = "Klasse_ULG_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Gefreiter = _GefreiterKeine + _GefreiterULG + _none;
// Obergefreiter
private _ObergefreiterKeine = "Klasse_Keine_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterULG = "Klasse_ULG_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterAttireFieldPack = "Klasse_Attire_FieldPack" call Nilia_fnc_Arsenal_Baustein;
private _Obergefreiter = _ObergefreiterKeine + _ObergefreiterAttireFieldPack + _ObergefreiterULG + _Gefreiter;
// Hauptgefreiter
private _HauptgefreiterKeine = "Klasse_Keine_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterULG = "Klasse_ULG_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterAttireCiv = "Klasse_Attire_Civ" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterAttireTacticalPack = "Klasse_Attire_TacticalPack" call Nilia_fnc_Arsenal_Baustein;
private _Hauptgefreiter = _HauptgefreiterKeine + _HauptgefreiterAttireCiv + _HauptgefreiterAttireTacticalPack + _HauptgefreiterULG + _Obergefreiter;
// Stabsgefreiter
private _StabsgefreiterKeine = "Klasse_Keine_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterULG = "Klasse_ULG_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterViperL = "Klasse_Attire_ViperL" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterKitbag = "Klasse_Attire_Kitbag" call Nilia_fnc_Arsenal_Baustein;
private _Stabsgefreiter = _StabsgefreiterKeine + _StabsgefreiterViperL + _StabsgefreiterKitbag + _StabsgefreiterULG + _Hauptgefreiter;
// Oberstabsgefreiter
private _OberstabsgefreiterKeine = "Klasse_Keine_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterULG = "Klasse_ULG_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterViper = "Klasse_Attire_Viper" call Nilia_fnc_Arsenal_Baustein;
private _Oberstabsgefreiter = _OberstabsgefreiterKeine + _OberstabsgefreiterViper + _OberstabsgefreiterULG + _Stabsgefreiter;
// Korporal
private _KorporalKeine = "Klasse_Keine_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalULG = "Klasse_ULG_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalTortilia = "Klasse_Attire_Tortilia" call Nilia_fnc_Arsenal_Baustein;
private _KorporalPredator = "Klasse_Attire_Predator" call Nilia_fnc_Arsenal_Baustein;
private _Korporal = _KorporalKeine + _KorporalTortilia + _KorporalPredator + _KorporalULG + _Oberstabsgefreiter;
// Stabskorporal
private _StabskorporalKeine = "Klasse_Keine_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalULG = "Klasse_ULG_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _Stabskorporal = _StabskorporalKeine + _StabskorporalULG + _Korporal;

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