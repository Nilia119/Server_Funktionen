//
//	Author: [EuDef]Nilia | Portal-Anbindung
//
//	Description:
//		Führt eine SQL-Abfrage über extDB3 aus und liefert die Zeilen.
//		Im geplanten Umfeld (spawn, remoteExec) asynchron mit Abholen in Teilen, damit auch große Tabellen
//		(Waffenklassen mit einigen hundert Einträgen) ankommen. Ohne geplantes Umfeld synchron.
//		Nur auf dem Server.
//
//	Parameter(s):
//		0: STRING - SQL-Anweisung (ohne Modus und Protokoll)
//		1: NUMBER - Wartezeit in Sekunden (optional, Standard 10)
//
//	Returns:
//		ARRAY - [true, Zeilen] oder [false, Fehlertext]
//
//	Example:
//		private _res = ["SELECT 1"] call Nilia_fnc_DB_Query;
//
params [["_sql", "", [""]], ["_timeout", 10, [0]]];

if (!isServer) exitWith { [false, "Nur auf dem Server"] };
if !(missionNamespace getVariable ["Nilia_DB_Bereit", false]) exitWith { [false, "Keine Datenbankverbindung"] };
if (_sql isEqualTo "") exitWith { [false, "Leere Abfrage"] };

private _protokoll = missionNamespace getVariable ["Nilia_DB_Protokoll", "SQL_PROTOCOL"];
private _ergebnis = "";

if (canSuspend) then {
	// Asynchron: [2,"ID"], dann mit 4:ID abholen; [3] = noch nicht fertig, [5] = Ergebnis kommt in Teilen über 5:ID
	private _antwort = parseSimpleArray ("extDB3" callExtension format ["2:%1:%2", _protokoll, _sql]);
	if !((_antwort param [0, 0]) isEqualTo 2) exitWith { _ergebnis = str _antwort; };
	private _schluessel = _antwort select 1;
	private _bis = diag_tickTime + _timeout;
	private _fertig = false;
	while { !_fertig } do {
		_ergebnis = "extDB3" callExtension format ["4:%1", _schluessel];
		switch (true) do {
			case (_ergebnis isEqualTo "[5]"): {
				_ergebnis = "";
				while { true } do {
					private _teil = "extDB3" callExtension format ["5:%1", _schluessel];
					if (_teil isEqualTo "") exitWith {};
					_ergebnis = _ergebnis + _teil;
				};
				_fertig = true;
			};
			case (_ergebnis isEqualTo "[3]"): {
				if (diag_tickTime > _bis) then {
					_ergebnis = "[0,""Zeitüberschreitung""]";
					_fertig = true;
				} else {
					uiSleep 0.05;
				};
			};
			default { _fertig = true; };
		};
	};
} else {
	_ergebnis = "extDB3" callExtension format ["0:%1:%2", _protokoll, _sql];
};

private _res = parseSimpleArray _ergebnis;
if ((_res param [0, 0]) isEqualTo 1) then {
	[true, _res param [1, []]]
} else {
	diag_log format ["[Paul] Datenbankfehler: %1 | Abfrage: %2", _ergebnis, _sql];
	[false, _ergebnis]
};
