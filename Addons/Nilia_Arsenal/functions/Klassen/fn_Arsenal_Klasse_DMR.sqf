//
//	Author: [EuDef] Nilia
//
//	Description:
//		Script Assigns items to arsenal based on Rank for Class DMR
//
//
//	Parameter(s):
//                  0: Rank of Player
//
//	Returns:
//		Array/Text
//
//	Example:
//		[] call Nilia_fnc_Arsenal_Klasse_DMR
//		[0] call Nilia_fnc_Arsenal_Klasse_DMR

params [["_unit", objNull, [objNull]], ["_rang", 0, [0]]];


// None
private _NoneKeine = "Klassen_Keine_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneDMR = "Klassen_DMR_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneAttireDMR = "Klassen_Attire_DMR" call Nilia_fnc_Arsenal_Baustein;
private _NoneAttireAssault = "Klassen_Attire_Assault" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsDMR = "Klassen_Items_DMR" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsLaserDesignator = "Klassen_Items_LaserDesignator" call Nilia_fnc_Arsenal_Baustein;
private _none = _NoneKeine + _NoneDMR + _NoneAttireDMR + _NoneAttireAssault + _NoneItemsDMR + _NoneItemsLaserDesignator;
// Gefreiter
private _GefreiterKeine = "Klassen_Keine_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterDMR = "Klassen_DMR_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Gefreiter = _GefreiterKeine + _GefreiterDMR + _none;
// Obergefreiter
private _ObergefreiterKeine = "Klassen_Keine_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterDMR = "Klassen_DMR_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterAttireFieldPack = "Klassen_Attire_FieldPack" call Nilia_fnc_Arsenal_Baustein;
private _Obergefreiter = _ObergefreiterKeine + _ObergefreiterAttireFieldPack + _ObergefreiterDMR + _Gefreiter;
// Hauptgefreiter
private _HauptgefreiterKeine = "Klassen_Keine_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterDMR = "Klassen_DMR_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterAttireCiv = "Klassen_Attire_Civ" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterAttireTacticalPack = "Klassen_Attire_TacticalPack" call Nilia_fnc_Arsenal_Baustein;
private _Hauptgefreiter = _HauptgefreiterKeine + _HauptgefreiterAttireCiv + _HauptgefreiterAttireTacticalPack + _HauptgefreiterDMR + _Obergefreiter;
// Stabsgefreiter
private _StabsgefreiterKeine = "Klassen_Keine_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterDMR = "Klassen_DMR_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterViperL = "Klassen_Attire_ViperL" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterKitbag = "Klassen_Attire_Kitbag" call Nilia_fnc_Arsenal_Baustein;
private _Stabsgefreiter = _StabsgefreiterKeine + _StabsgefreiterViperL + _StabsgefreiterKitbag +_StabsgefreiterDMR + _Hauptgefreiter;
// Oberstabsgefreiter
private _OberstabsgefreiterKeine = "Klassen_Keine_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterDMR = "Klassen_DMR_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterViper = "Klassen_Attire_Viper" call Nilia_fnc_Arsenal_Baustein;
private _Oberstabsgefreiter = _OberstabsgefreiterKeine + _OberstabsgefreiterViper + _OberstabsgefreiterDMR + _Stabsgefreiter;
// Korporal
private _KorporalKeine = "Klassen_Keine_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalDMR = "Klassen_DMR_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalTortilia = "Klassen_Attire_Tortilia" call Nilia_fnc_Arsenal_Baustein;
private _KorporalPredator = "Klassen_Attire_Predator" call Nilia_fnc_Arsenal_Baustein;
private _Korporal = _KorporalKeine + _KorporalDMR + _KorporalTortilia + _KorporalPredator + _Oberstabsgefreiter;
// Stabskorporal
private _StabskorporalKeine = "Klassen_Keine_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalDMR = "Klassen_DMR_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _Stabskorporal = _StabskorporalKeine + _StabskorporalDMR + _Korporal;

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