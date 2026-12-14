//
//	Author: [EuDef] Nilia
//
//	Description:
//		Script Assigns items to arsenal based on Rank for Class Standard
//
//
//	Parameter(s):
//                  0: Rank of Player
//
//	Returns:
//		Array/Text
//
//	Example:
//		[] call Nilia_fnc_Arsenal_Klasse_Standard
//		[0] call Nilia_fnc_Arsenal_Klasse_Standard

params [["_unit", objNull, [objNull]], ["_rang", 0, [0]]];


// None
private _NoneKeine = "Klassen_Keine_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneStandard = "Klassen_Standard_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneAssaultM = "Klassen_Attire_Assault_Medic" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsEH = "Klassen_Items_EH" call Nilia_fnc_Arsenal_Baustein;
private _none = _NoneKeine + _NoneStandard + _NoneAssaultM + _NoneItemsEH;
// Gefreiter
private _GefreiterKeine = "Klassen_Keine_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterStandard = "Klassen_Standard_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Gefreiter = _GefreiterKeine + _GefreiterStandard + _none;
// Obergefreiter
private _ObergefreiterKeine = "Klassen_Keine_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterStandard = "Klassen_Standard_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterKitbagM = "Klassen_Attire_Kitbag_Medic" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterAssaultMC = "Klassen_Attire_Assault_Medic_Camo" call Nilia_fnc_Arsenal_Baustein;
private _Obergefreiter = _ObergefreiterKeine + _ObergefreiterStandard + _ObergefreiterKitbagM + _ObergefreiterAssaultMC + _Gefreiter;
// Hauptgefreiter
private _HauptgefreiterKeine = "Klassen_Keine_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterStandard = "Klassen_Standard_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Hauptgefreiter = _HauptgefreiterKeine + _HauptgefreiterStandard + _Obergefreiter;
// Stabsgefreiter
private _StabsgefreiterKeine = "Klassen_Keine_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterStandard = "Klassen_Standard_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterKitbagMC = "Klassen_Attire_Kitbag_Medic_Camo" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterMedicBp = "Klassen_Attire_Backpacks" call Nilia_fnc_Arsenal_Baustein;
private _Stabsgefreiter = _StabsgefreiterKeine + _StabsgefreiterStandard + _StabsgefreiterKitbagMC + _StabsgefreiterMedicBp + _Hauptgefreiter;
// Oberstabsgefreiter
private _OberstabsgefreiterKeine = "Klassen_Keine_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterStandard = "Klassen_Standard_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Oberstabsgefreiter = _OberstabsgefreiterKeine + _OberstabsgefreiterStandard + _Stabsgefreiter;
// Korporal
private _KorporalKeine = "Klassen_Keine_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalStandard = "Klassen_Standard_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _Korporal = _KorporalKeine + _KorporalStandard + _Oberstabsgefreiter;
// Stabskorporal
private _StabskorporalKeine = "Klassen_Keine_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalStandard = "Klassen_Standard_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _Stabskorporal = _StabskorporalKeine + _StabskorporalStandard + _Korporal;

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