//
//	Author: [EuDef] Nilia
//
//	Description:
//		Script Assigns items to arsenal based on Rank for Class Sniper
//
//
//	Parameter(s):
//                  0: Rank of Player
//
//	Returns:
//		Array/Text
//
//	Example:
//		[] call Nilia_fnc_Arsenal_Klasse_Sniper
//		[0] call Nilia_fnc_Arsenal_Klasse_Sniper

params [["_unit", objNull, [objNull]], ["_rang", 0, [0]]];


// None
private _NoneKeine = "Klassen_Keine_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneSniper = "Klassen_Sniper_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsSan = "Klassen_Items_SanItems" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsSniperKlasse = "Klassen_Items_Sniper" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsDMRKlasse = "Klassen_Items_DMR" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemscTABs = "Klassen_Items_cTABs" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemscTABs1 = "Klassen_Items_cTABs1" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsLaserDesignator = "Klassen_Items_LaserDesignator" call Nilia_fnc_Arsenal_Baustein;
private _NoneKitbagMC = "Klassen_Attire_Kitbag_Medic_Camo" call Nilia_fnc_Arsenal_Baustein;
private _NoneGhillie = "Klassen_Attire_Ghillie" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsEH = "Klassen_Items_EH" call Nilia_fnc_Arsenal_Baustein;
private _NoneRF = "Klassen_Items_StvGrpFhr" call Nilia_fnc_Arsenal_Baustein;
private _none = _NoneKeine + _NoneSniper + _NoneItemsSan + _NoneItemsSniperKlasse + _NoneItemsDMRKlasse + _NoneItemscTABs + _NoneItemscTABs1 + _NoneItemsLaserDesignator + _NoneKitbagMC + _NoneGhillie + _NoneItemsEH + _NoneRF;
// Gefreiter
private _GefreiterKeine = "Klassen_Keine_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterSniper = "Klassen_Sniper_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Gefreiter = _GefreiterKeine + _GefreiterSniper + _none;
// Obergefreiter
private _ObergefreiterKeine = "Klassen_Keine_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterSniper = "Klassen_Sniper_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Obergefreiter = _ObergefreiterKeine + _ObergefreiterSniper + _Gefreiter;
// Hauptgefreiter
private _HauptgefreiterKeine = "Klassen_Keine_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterSniper = "Klassen_Sniper_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Hauptgefreiter = _HauptgefreiterKeine + _HauptgefreiterSniper + _Obergefreiter;
// Stabsgefreiter
private _StabsgefreiterKeine = "Klassen_Keine_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterSniper = "Klassen_Sniper_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterAssaultMC = "Klassen_Attire_Assault_Medic_Camo" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterMedicBp = "Klassen_Attire_Backpacks" call Nilia_fnc_Arsenal_Baustein;
private _Stabsgefreiter = _StabsgefreiterKeine + _StabsgefreiterSniper + _StabsgefreiterAssaultMC + _StabsgefreiterMedicBp + _Hauptgefreiter;
// Oberstabsgefreiter
private _OberstabsgefreiterKeine = "Klassen_Keine_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterSniper = "Klassen_Sniper_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Oberstabsgefreiter = _OberstabsgefreiterKeine + _OberstabsgefreiterSniper + _Stabsgefreiter;
// Korporal
private _KorporalKeine = "Klassen_Keine_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalSniper = "Klassen_Sniper_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _Korporal = _KorporalKeine + _KorporalSniper + _Oberstabsgefreiter;
// Stabskorporal
private _StabskorporalKeine = "Klassen_Keine_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalSniper = "Klassen_Sniper_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _Stabskorporal = _StabskorporalKeine + _StabskorporalSniper + _Korporal;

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