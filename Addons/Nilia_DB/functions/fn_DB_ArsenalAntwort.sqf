//
//	Author: [EuDef]Nilia | Portal-Anbindung
//
//	Description:
//		Client: Nimmt die Antwort von Nilia_fnc_DB_ArsenalAnfrage an.
//		Nilia_DB_Rang = [Rang_Zahl, vom Portal gesetzt] (nur wenn die Nutzertabelle lesbar war),
//		Nilia_DB_SpielerItems = [true, Zeilen] (nur wenn Arsenal_Spieler lesbar war),
//		Nilia_DB_ArsenalAntwort = die ganze Antwort, darauf wartet Nilia_fnc_Arsenal_NeuLaden.
//
//	Parameter(s):
//		0: STRING - Kennung der Anfrage
//		1: BOOL   - Rang gelesen
//		2: NUMBER - Rang_Zahl (0, wenn keine Zeile)
//		3: BOOL   - Rang vom Portal gesetzt
//		4: BOOL   - Spieler-Items gelesen
//		5: ARRAY  - Zeilen [Klassenname, Alle, Nur_Waffenklassen, Ausser_Waffenklassen, Immer_erlaubt]
//		6: BOOL   - Waffenklassen neu gelesen
//		7: ARRAY  - Waffenklassen als Paare (siehe Nilia_fnc_DB_LadeWaffenklassen)
//
//	Returns:
//		nichts
//
params [["_id", ""], ["_rangOk", false], ["_rangZahl", 0], ["_rangGesetzt", false], ["_itemsOk", false], ["_zeilen", []], ["_waffenOk", false], ["_paare", []]];

if (!hasInterface) exitWith {};

if (_rangOk isEqualTo true) then {
	missionNamespace setVariable ["Nilia_DB_Rang", [_rangZahl, _rangGesetzt]];
};
if (_waffenOk isEqualTo true) then {
	// Neu gelesene Waffenklassen nur lokal; die HashMap baut Nilia_fnc_Arsenal_NeuLaden
	missionNamespace setVariable ["Nilia_DB_ArsenalPaare", _paare];
};
if (_itemsOk isEqualTo true) then {
	missionNamespace setVariable ["Nilia_DB_SpielerItems", [true, _zeilen]];
};
// Erster DB-Stand nach dem Join: ein vorher gebautes Arsenal (ohne DB-Daten) verwerfen
if (_id isEqualTo "start" && { !isNil "Nilia_Arsenal_Cache" }) then {
	missionNamespace setVariable ["Nilia_Arsenal_Cache", nil];
	if (!isNull player && { (player getVariable ["Nilia_Klasse", ""]) != "" }) then {
		[true] call Nilia_fnc_Arsenal_Bauen;
	};
};
missionNamespace setVariable ["Nilia_DB_ArsenalAntwort", _this];
