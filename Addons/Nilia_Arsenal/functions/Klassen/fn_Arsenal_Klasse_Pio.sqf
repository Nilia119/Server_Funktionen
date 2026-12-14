//
//	Author: [EuDef] Nilia
//
//	Description:
//		Script Assigns items to arsenal based on Rank for Class Kompakt2
//
//
//	Parameter(s):
//                  0: Rank of Player
//
//	Returns:
//		Array/Text
//
//	Example:
//		[] call Nilia_fnc_Arsenal_Klasse_Kompakt2
//		[0] call Nilia_fnc_Arsenal_Klasse_Kompakt2

params [["_unit", objNull, [objNull]], ["_rang", 0, [0]]];


// None
private _NoneKeine = "Klassen_Keine_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneKompakt2 = "Klassen_Kompakt2_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsPio = "Klassen_Items_Pio" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsBreacher = "Klassen_Items_Breacher" call Nilia_fnc_Arsenal_Baustein;
private _NoneTortilia = "Klassen_Attire_Tortilia" call Nilia_fnc_Arsenal_Baustein;
private _NonePredator = "Klassen_Attire_Predator" call Nilia_fnc_Arsenal_Baustein;
private _NoneUAV = "Klassen_Attire_UAV" call Nilia_fnc_Arsenal_Baustein;
private _none = _NoneKeine + _NoneKompakt2 + _NoneItemsPio + _NoneItemsBreacher + _NoneTortilia + _NonePredator + _NoneUAV;
// Gefreiter
private _GefreiterKeine = "Klassen_Keine_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterKompakt2 = "Klassen_Kompakt2_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterAssault = "Klassen_Attire_Assault" call Nilia_fnc_Arsenal_Baustein;
private _Gefreiter = _GefreiterKeine + _GefreiterKompakt2 + _GefreiterAssault + _none;
// Obergefreiter
private _ObergefreiterKeine = "Klassen_Keine_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterKompakt2 = "Klassen_Kompakt2_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterFieldPack = "Klassen_Attire_FieldPack" call Nilia_fnc_Arsenal_Baustein;
private _Obergefreiter = _ObergefreiterKeine + _ObergefreiterKompakt2 + _ObergefreiterFieldPack + _Gefreiter;
// Hauptgefreiter
private _HauptgefreiterKeine = "Klassen_Keine_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterKompakt2 = "Klassen_Kompakt2_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterCiv = "Klassen_Attire_Civ" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterTacticalPack = "Klassen_Attire_TacticalPack" call Nilia_fnc_Arsenal_Baustein;
private _Hauptgefreiter = _HauptgefreiterKeine + _HauptgefreiterKompakt2 + _HauptgefreiterCiv + _HauptgefreiterTacticalPack + _Obergefreiter;
// Stabsgefreiter
private _StabsgefreiterKeine = "Klassen_Keine_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterKompakt2 = "Klassen_Kompakt2_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterViperL = "Klassen_Attire_ViperL" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterKitbag = "Klassen_Attire_Kitbag" call Nilia_fnc_Arsenal_Baustein;
private _Stabsgefreiter = _StabsgefreiterKeine + _StabsgefreiterKompakt2 + _StabsgefreiterViperL + _StabsgefreiterKitbag + _Hauptgefreiter;
// Oberstabsgefreiter
private _OberstabsgefreiterKeine = "Klassen_Keine_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterKompakt2 = "Klassen_Kompakt2_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterViper = "Klassen_Attire_Viper" call Nilia_fnc_Arsenal_Baustein;
private _Oberstabsgefreiter = _OberstabsgefreiterKeine + _OberstabsgefreiterKompakt2 + _OberstabsgefreiterViper + _Stabsgefreiter;
// Korporal
private _KorporalKeine = "Klassen_Keine_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalKompakt2 = "Klassen_Kompakt2_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _Korporal = _KorporalKeine + _KorporalKompakt2 + _Oberstabsgefreiter;
// Stabskorporal
private _StabskorporalKeine = "Klassen_Keine_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalKompakt2 = "Klassen_Kompakt2_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _Stabskorporal = _StabskorporalKeine + _StabskorporalKompakt2 + _Korporal;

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