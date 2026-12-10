//
//	Author: [EuDef] Nilia | Portal-Anbindung
//
//	Description:
//		Spielerspezifische Items. Kommen aus der Arma-DB (Tabelle Arsenal_Spieler): von Hand im Portal vergeben
//		oder im Punkteshop gekauft. Je Zeile gilt genau eine Variante:
//		  Alle = 1                → in jeder Waffenklasse
//		  Nur_Waffenklassen       → nur in diesen Waffenklassen (Komma-Liste, z. B. „Kompakt1,Kompakt2“)
//		  Ausser_Waffenklassen    → in allen außer diesen
//		  nichts davon gesetzt    → wie Alle
//		Maßgeblich ist die Waffenklasse der gewählten Rolle (Nilia_Waffenklasse, gesetzt beim Laden des Loadouts).
//		Setzt die Mission Nilia_MNS_PlayerItemsIgnore = true (oder 1), gelten nur Zeilen mit Immer_erlaubt = 1.
//		Ohne Datenbank (Editor, Einzelspieler ohne extDB3) gibt es nur die Grundausstattung unten.
//
//	Parameter(s):
//		0: OBJECT - Spieler
//		1: BOOL   - Zeilen kommen aus der Datenbank (sonst Rückfall)
//		2: ARRAY  - Zeilen [Klassenname, Alle, Nur_Waffenklassen, Ausser_Waffenklassen, Immer_erlaubt]
//
//	Returns:
//		nichts, setzt Nilia_SpielerItems am Spieler
//
//	Example:
//		[player, true, _zeilen] call Nilia_fnc_Arsenal_Playeritems

params [["_unit", objNull, [objNull]], ["_ausDB", false, [false]], ["_zeilen", [], [[]]]];
private _items = ["itemCompass"];

if (_ausDB) then {
	private _ignorieren = missionNamespace getVariable ["Nilia_MNS_PlayerItemsIgnore", false];
	if (_ignorieren isEqualType 0) then { _ignorieren = _ignorieren != 0; };
	if !(_ignorieren isEqualType true) then { _ignorieren = false; };

	private _waffenklasse = toLower (_unit getVariable ["Nilia_Waffenklasse", ""]);
	private _zahl = { if (_this isEqualType "") then { parseNumber _this } else { _this } };
	private _liste = { (toLower _this) splitString ", ;" };
	private _anzahl = 0;

	{
		_x params [["_klassenname", ""], ["_alle", 0], ["_nur", ""], ["_ausser", ""], ["_immer", 0]];
		private _erlaubt = (_immer call _zahl) isEqualTo 1 || { !_ignorieren };
		if (_erlaubt && { _klassenname isEqualType "" } && { _klassenname != "" }) then {
			private _nurListe = if (_nur isEqualType "") then { _nur call _liste } else { [] };
			private _ausserListe = if (_ausser isEqualType "") then { _ausser call _liste } else { [] };
			private _passt = switch (true) do {
				case ((_alle call _zahl) isEqualTo 1): { true };
				case !(_nurListe isEqualTo []): { _waffenklasse in _nurListe };
				case !(_ausserListe isEqualTo []): { !(_waffenklasse in _ausserListe) };
				default { true };
			};
			if (_passt) then {
				_items pushBackUnique _klassenname;
				_anzahl = _anzahl + 1;
			};
		};
	} forEach _zeilen;

	if (_anzahl > 0) then {
		systemChat format ["Du hast %1 eigene Items aus dem Portal.", _anzahl];
	};
} else {
	// Rückfall ohne Datenbank: Testeintrag für den Editor bzw. Einzelspieler
	if (getPlayerUID _unit isEqualTo "_SP_PLAYER_") then {
		_items = ["hlc_wp_M16A1", "itemCompass"];
	};
};

_unit setVariable ["Nilia_SpielerItems", _items];
