//
//	Author: [EuDef] Nilia | Portal-Anbindung
//
//	Description:
//		Spielerspezifische Items. Kommen aus der Arma-DB (Tabelle Arsenal_Spieler): von Hand im Portal vergeben
//		oder im Punkteshop gekauft. Je Zeile, in dieser Reihenfolge:
//		  Nur_Waffenklassen       → nur in diesen Waffenklassen (Komma-Liste, z. B. „Kompakt1,Kompakt2“)
//		  Ausser_Waffenklassen    → in allen außer diesen
//		  sonst (Alle = 1 oder nichts gesetzt) → in jeder Waffenklasse
//		Eine gesetzte Beschränkung gilt also auch, wenn Alle = 1 ist.
//		Klassenname darf mehrere Klassennamen enthalten (getrennt durch Komma, Semikolon oder Leerzeichen).
//		Prüfen in der Debug-Konsole: Nilia_Arsenal_SpielerItemsPruefung → [Waffenklasse, [[Klassenname, aufgenommen, Grund], ...]]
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
	// 1/0, "1"/"0", true/false, "true"/"false" aus der DB als Wahrheitswert
	private _ja = {
		if (_this isEqualType true) exitWith { _this };
		if (_this isEqualType 0) exitWith { _this != 0 };
		if (_this isEqualType "") exitWith { (toLower _this) in ["1", "true", "ja", "yes", "b'1'"] };
		false
	};
	// Komma-/Semikolon-/Leerzeichen-Liste; nimmt auch ["a","b"] und leere Werte an
	private _liste = {
		if (_this isEqualType []) exitWith { _this apply { toLower str _x } };
		if !(_this isEqualType "") exitWith { [] };
		((toLower _this) splitString ",; []""") select { _x != "" }
	};
	private _anzahl = 0;
	private _pruefung = [];

	{
		_x params [["_klassennamen", ""], ["_alle", 0], ["_nur", ""], ["_ausser", ""], ["_immer", 0]];
		private _nurListe = _nur call _liste;
		private _ausserListe = _ausser call _liste;

		// Beschränkung nach Waffenklasse hat Vorrang vor "Alle"
		private _grund = switch (true) do {
			case (_ignorieren && { !(_immer call _ja) }): { "Mission ignoriert Spieler-Items" };
			case !(_nurListe isEqualTo []): { ["nicht in Nur_Waffenklassen", ""] select (_waffenklasse in _nurListe) };
			case !(_ausserListe isEqualTo []): { ["in Ausser_Waffenklassen", ""] select !(_waffenklasse in _ausserListe) };
			default { "" };
		};

		// Ein Feld darf mehrere Klassennamen enthalten (Komma, Semikolon, Leerzeichen)
		private _namen = if (_klassennamen isEqualType "") then { (_klassennamen splitString ",; ") select { _x != "" } } else { [] };
		{
			if (_grund isEqualTo "") then {
				_items pushBackUnique _x;
				_anzahl = _anzahl + 1;
			};
			_pruefung pushBack [_x, _grund isEqualTo "", _grund];
		} forEach _namen;
	} forEach _zeilen;

	// Für die Debug-Konsole: [Klassenname, aufgenommen, Grund], Waffenklasse
	missionNamespace setVariable ["Nilia_Arsenal_SpielerItemsPruefung", [_waffenklasse, _pruefung]];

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
