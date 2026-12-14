//
//	Author: [EuDef] Nilia
//
//	Description:
//		This File Contains an Array to add to an Whitelisted ACE-Arsenal
//      Klasse: Allgemeine Items
//      Rang: Korporal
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
//		#include "Klassen\Keine\Korporal.hpp"
//

// Portal-Anbindung: Stand aus der Arma-DB (HashMap Nilia_DB_Arsenal, Nilia_fnc_Arsenal_DBPool), die Liste unten gilt nur ohne Datenbank
["Keine", 6, [
    "EUFOR_Helmets_Viper_Fleck_Spec","EUFOR_Helmets_Viper_Multi_Spec","EUFOR_Helmets_Viper_Schnee_Spec","EUFOR_Helmets_Viper_Tropen_Spec","EUFOR_Helmets_Viper_TropenD_Spec",
    "hlc_60Rnd_545x39_EP_rpk","hlc_60Rnd_545x39_b_rpk","hlc_60Rnd_545x39_m_rpk","hlc_60Rnd_545x39_t_rpk", // Ak 5,54 60rnd.
    "hlc_75Rnd_762x39_AP_rpk","hlc_75Rnd_762x39_b_rpk","hlc_75Rnd_762x39_m_rpk","hlc_75Rnd_762x39_t_rpk", // AK 7,62 75rnd.
    "CUP_20Rnd_B_AA12_HE","CUP_5Rnd_B_Saiga12_HE", // Shotgun HE
    "CUP_hgun_Deagle"
]] call Nilia_fnc_Arsenal_DBPool