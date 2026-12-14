//
//	Author: [EuDef] Nilia | Portal-Anbindung
//
//	Description:
//		Client: Rang_Zahl aus dem Portal (Nutzertabelle der Arma-DB), wie ihn Nilia_fnc_DB_ArsenalAntwort zuletzt
//		abgelegt hat. -1 heißt: keinen DB-Rang verwenden, sondern wie bisher den Rang aus dem Spielernamen ableiten.
//		Das ist so, wenn die Datenbank nicht erreichbar war (Editor, Einzelspieler ohne extDB3) oder wenn die Mission
//		Nilia_MNS_RangAusName = true setzt und das Portal für diese SteamID noch keinen Rang geschrieben hat
//		(Übergangszeit, solange nicht alle ihr Steam-Konto im Portal verknüpft haben).
//		Sonst gilt: keine Zeile = 0, Sichtbar ist ein Item, wenn Rang_Zahl mindestens seine Stufe ist.
//
//	Parameter(s):
//		keine
//
//	Returns:
//		NUMBER - Rang_Zahl oder -1
//
//	Example:
//		private _rang = [] call Nilia_fnc_Arsenal_RangAusDB;
//
private _db = missionNamespace getVariable ["Nilia_DB_Rang", []];
if !(_db isEqualType []) exitWith { -1 };
if (_db isEqualTo []) exitWith { -1 };
_db params [["_zahl", 0, [0]], ["_gesetzt", false, [false]]];

private _ausName = missionNamespace getVariable ["Nilia_MNS_RangAusName", false];
if (_ausName isEqualType 0) then { _ausName = _ausName != 0; };
if (!_gesetzt && { _ausName isEqualTo true }) exitWith { -1 };

_zahl
