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
private _NoneItemsSan = "Klassen_Items_SanItems" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsSniperKlasse = "Klassen_Items_Sniper" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsDMRKlasse = "Klassen_Items_DMR" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemscTABs = "Klassen_Items_cTABs" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemscTABs1 = "Klassen_Items_cTABs1" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsLaserDesignator = "Klassen_Items_LaserDesignator" call Nilia_fnc_Arsenal_Baustein;
private _NoneKitbagMC = "Klassen_Attire_Kitbag_Medic_Camo" call Nilia_fnc_Arsenal_Baustein;
private _NoneGhillie = "Klassen_Attire_Ghillie" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsEH = "Klassen_Items_EH" call Nilia_fnc_Arsenal_Baustein;
private _NoneTortiliaM = "Klassen_Attire_Tortilia_Medic" call Nilia_fnc_Arsenal_Baustein;
private _NoneRF = "Klassen_Items_StvGrpFhr" call Nilia_fnc_Arsenal_Baustein;
private _none = _NoneKeine + _NoneDMR + _NoneItemsSan + _NoneItemsSniperKlasse + _NoneItemsDMRKlasse + _NoneItemscTABs + _NoneItemscTABs1 + _NoneItemsLaserDesignator + _NoneKitbagMC + _NoneGhillie + _NoneItemsEH + _NoneTortiliaM + _NoneRF;
// Gefreiter
private _GefreiterKeine = "Klassen_Keine_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterDMR = "Klassen_DMR_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Gefreiter = _GefreiterKeine + _GefreiterDMR + _none;
// Obergefreiter
private _ObergefreiterKeine = "Klassen_Keine_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterDMR = "Klassen_DMR_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Obergefreiter = _ObergefreiterKeine + _ObergefreiterDMR + _Gefreiter;
// Hauptgefreiter
private _HauptgefreiterKeine = "Klassen_Keine_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterDMR = "Klassen_DMR_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Hauptgefreiter = _HauptgefreiterKeine + _HauptgefreiterDMR + _Obergefreiter;
// Stabsgefreiter
private _StabsgefreiterKeine = "Klassen_Keine_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterDMR = "Klassen_DMR_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterAssaultMC = "Klassen_Attire_Assault_Medic_Camo" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterMedicBp = "Klassen_Attire_Backpacks" call Nilia_fnc_Arsenal_Baustein;
private _Stabsgefreiter = _StabsgefreiterKeine + _StabsgefreiterDMR + _StabsgefreiterAssaultMC + _StabsgefreiterMedicBp + _Hauptgefreiter;
// Oberstabsgefreiter
private _OberstabsgefreiterKeine = "Klassen_Keine_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterDMR = "Klassen_DMR_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Oberstabsgefreiter = _OberstabsgefreiterKeine + _OberstabsgefreiterDMR + _Stabsgefreiter;
// Korporal
private _KorporalKeine = "Klassen_Keine_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalDMR = "Klassen_DMR_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _Korporal = _KorporalKeine + _KorporalDMR + _Oberstabsgefreiter;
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