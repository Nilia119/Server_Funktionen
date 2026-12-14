//
//	Author: [EuDef] Nilia
//
//	Description:
//		This File Contains an Array to add to an Whitelisted ACE-Arsenal
//      Klasse: Sniper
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
["Sniper", 0, [
        "hlc_rifle_awcovert_BL","hlc_rifle_awcovert_FDE","hlc_rifle_awcovert","hlc_rifle_awmagnum_BL","hlc_rifle_awMagnum_BL_ghillie","hlc_rifle_awmagnum_FDE",
        "hlc_rifle_awMagnum_FDE_ghillie","hlc_rifle_awmagnum","hlc_rifle_awMagnum_OD_ghillie","srifle_GM6_F",
        "hlc_wp_SSR_Blk","hlc_WP_SSR","hlc_wp_SSR_camo" //DMR
]] call Nilia_fnc_Arsenal_DBPool;

// MissionNamespace Items anhängen
private _MnsItems = missionNamespace getVariable ["Nilia_MNS_Sniper", []];
if !(_MnsItems isEqualType []) then { _MnsItems = ["itemCompass"]; };

// Rückgabe: Original + MNS
_baseItems + _MnsItems