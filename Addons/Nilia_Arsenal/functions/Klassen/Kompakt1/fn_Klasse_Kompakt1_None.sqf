//
//	Author: [EuDef] Nilia
//
//	Description:
//		This File Contains an Array to add to an Whitelisted ACE-Arsenal
//      Klasse: Kompakt1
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
//		#include "Klassen\Standard\None.hpp"
//
// Portal-Anbindung: Stand aus der Arma-DB (HashMap Nilia_DB_Arsenal, Nilia_fnc_Arsenal_DBPool), die Liste unten gilt nur ohne Datenbank
private _baseItems =
["Kompakt1", 0, [
	"RM277C_F","RM277C_Blk_F","RM277C_Khk_F",
	"hlc_smg_mp510","hlc_mp510_tac","SMG_03C_TR_camo","SMG_03C_TR_hex","SMG_03C_TR_khaki","SMG_03C_TR_black"
]] call Nilia_fnc_Arsenal_DBPool;

// MissionNamespace Items anhängen
private _MnsItems = missionNamespace getVariable ["Nilia_MNS_Kompakt1", []];
if !(_MnsItems isEqualType []) then { _MnsItems = ["itemCompass"]; };

// Rückgabe: Original + MNS
_baseItems + _MnsItems