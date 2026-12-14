//
//	Author: [EuDef] Nilia
//
//	Description:
//		This File Contains an Array to add to an Whitelisted ACE-Arsenal
//      Klasse: Allgemeine Items
//      Rang: keiner
//
//	Important:
//      The Last Item cannot have a Comma! All other MUST have commas after each Item!
//
//	Parameter(s):
//
//	Returns:
//		CONTENT
//
//	Example:
//		#include "Klassen\Keine\None.hpp"
//
// Portal-Anbindung: Stand aus der Arma-DB (HashMap Nilia_DB_Arsenal, Nilia_fnc_Arsenal_DBPool), die Liste unten gilt nur ohne Datenbank
private _baseItems =
["Keine", 0, [
  "CUP_hgun_FlareGun","hlc_pistol_P226R_357Combat"
]] call Nilia_fnc_Arsenal_DBPool;

// MissionNamespace Items anhängen
private _MnsItems = missionNamespace getVariable ["Nilia_MNS_Allgemein", []];
if !(_MnsItems isEqualType []) then { _MnsItems = ["itemCompass"]; };

// Rückgabe: Original + MNS
_baseItems + _MnsItems