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
private _NoneKeine = "Klassen_Keine_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneULG = "Klassen_ULG_None" call Nilia_fnc_Arsenal_Baustein;
private _NoneRadio = "Klassen_Attire_ZgFhr" call Nilia_fnc_Arsenal_Baustein;
private _NonecTABs = "Klassen_Items_cTABs" call Nilia_fnc_Arsenal_Baustein;
private _NonecTABs1 = "Klassen_Items_cTABs1" call Nilia_fnc_Arsenal_Baustein;
private _NoneLaser = "Klassen_Items_LaserDesignator" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsSan = "Klassen_Items_SanItems" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsSanKlasse = "Klassen_Items_San" call Nilia_fnc_Arsenal_Baustein;
private _NoneRF = "Klassen_Items_StvGrpFhr" call Nilia_fnc_Arsenal_Baustein;
private _NoneItemsZgFhr = "Klassen_Items_ZgFhr" call Nilia_fnc_Arsenal_Baustein;
private _NoneTortiliaM = "Klassen_Attire_Tortilia_Medic" call Nilia_fnc_Arsenal_Baustein;
private _NoneUAV = "Klassen_Attire_UAV" call Nilia_fnc_Arsenal_Baustein;
private _none = _NoneKeine + _NoneRadio + _NonecTABs + _NonecTABs1 + _NoneLaser + _NoneRF + _NoneItemsSan + _NoneItemsSanKlasse + _NoneItemsZgFhr + _NoneTortiliaM + _NoneUAV + _NoneULG;
// Gefreiter
private _GefreiterKeine = "Klassen_Keine_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _GefreiterULG = "Klassen_ULG_Gefreiter" call Nilia_fnc_Arsenal_Baustein;
private _Gefreiter = _GefreiterKeine + _GefreiterULG + _none;
// Obergefreiter
private _ObergefreiterKeine = "Klassen_Keine_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterULG = "Klassen_ULG_Obergefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterTortiliaMC = "Klassen_Attire_Tortilia_Medic_Camo" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterKitbagM = "Klassen_Attire_Kitbag_Medic" call Nilia_fnc_Arsenal_Baustein;
private _Obergefreiter = _ObergefreiterKeine + _ObergefreiterULG + _ObergefreiterTortiliaMC + _ObergefreiterKitbagM + _Gefreiter;
// Hauptgefreiter
private _HauptgefreiterKeine = "Klassen_Keine_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterULG = "Klassen_ULG_Hauptgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _HauptgefreiterAssaultM = "Klassen_Attire_Assault_Medic" call Nilia_fnc_Arsenal_Baustein;
private _Hauptgefreiter = _HauptgefreiterKeine + _HauptgefreiterULG + _HauptgefreiterAssaultM + _Obergefreiter;
// Stabsgefreiter
private _StabsgefreiterKeine = "Klassen_Keine_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterULG = "Klassen_ULG_Stabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterKitbagMC = "Klassen_Attire_Kitbag_Medic_Camo" call Nilia_fnc_Arsenal_Baustein;
private _Stabsgefreiter = _StabsgefreiterKeine + _StabsgefreiterULG + _StabsgefreiterKitbagMC + _Hauptgefreiter;
// Oberstabsgefreiter
private _OberstabsgefreiterKeine = "Klassen_Keine_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _OberstabsgefreiterULG = "Klassen_ULG_Oberstabsgefreiter" call Nilia_fnc_Arsenal_Baustein;
private _ObergefreiterAssaultMC = "Klassen_Attire_Assault_Medic_Camo" call Nilia_fnc_Arsenal_Baustein;
private _StabsgefreiterMedicBp = "Klassen_Attire_Backpacks" call Nilia_fnc_Arsenal_Baustein;
private _Oberstabsgefreiter = _OberstabsgefreiterKeine + _OberstabsgefreiterULG + _ObergefreiterAssaultMC + _StabsgefreiterMedicBp + _Stabsgefreiter;
// Korporal
private _KorporalKeine = "Klassen_Keine_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _KorporalULG = "Klassen_ULG_Korporal" call Nilia_fnc_Arsenal_Baustein;
private _Korporal = _KorporalKeine + _KorporalULG + _Oberstabsgefreiter;
// Stabskorporal
private _StabskorporalKeine = "Klassen_Keine_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
private _StabskorporalULG = "Klassen_ULG_Stabskorporal" call Nilia_fnc_Arsenal_Baustein;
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