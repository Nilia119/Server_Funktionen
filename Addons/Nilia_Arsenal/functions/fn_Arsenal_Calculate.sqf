//
//	Author: [EuDef]Nilia
//
//	Description:
//		Script zum Erstellen eines Spielerspezifischen Arsenals, basierend auf der aktuellen klasse und den Rang.
//
//	Parameter(s):
//                  0: Name des Objektes auf das das Arsenal angewendet werden soll
//
//	Returns:
//		BOOLEAN
//
//	Example:
//		[] call Nilia_fnc_Arsenal_Calculate
//		[this] call Nilia_fnc_Arsenal;
//
//Arsenal stand 27.10.2024

/*
Was muss passieren:
ERLEDIGT: Das Script muss auf einen Objekt eine aktion "Arsenal öffnen" erstellen, wenn ausgewählt, dann:
Script prüft den Spielernamen,
Script prüft den Rang,
Script prüft die "Globale Spieler Klasse",
Script ersetzt die Ergebnisse durch Items,
Script öffnet ein Arsenal Basierend auf den Egebnissen und Standard Items,
Hint "Klasse, Rang, Namesitems"
 Funktion "Admin" die allen Klassen >10 alle Items gibt z.B. eine Whitelist
*/

//if (!hasInterface) exitWith {};

// Portal-Anbindung: Vor dem Öffnen holt der Client beim Server frisch Rang_Zahl und Spieler-Items aus der Arma-DB
// (Käufe im Punkteshop kommen so auch während der Mission an). Gibt es keine Datenbank, gilt das bisherige Verhalten
// (Rang aus dem Namen, keine eigenen Items); antwortet der Server nicht binnen 5 Sekunden, der zuletzt bekannte Rang.

params [["_object", objNull, [objNull]]];

// Doppelklick abfangen; nach 15 Sekunden gilt eine hängende Berechnung als erledigt
if (diag_tickTime < (missionNamespace getVariable ["Nilia_Arsenal_LaedtBis", 0])) exitWith {
        systemChat "Arsenal wird gerade berechnet …";
};
missionNamespace setVariable ["Nilia_Arsenal_LaedtBis", diag_tickTime + 15];

[] spawn {
        //Deklariere Variabeln
        private _unit = player;

        //Deklariere Globale Variabeln
        _unit setVariable ["Nilia_SpielerItems", ["itemMap"]];
        _unit setVariable ["Nilia_RangKlassenItems", ["itemMap"]];
        _unit setVariable ["Nilia_AllgemeineItems", ["itemMap"]];

        //Frischen Stand vom Server holen (Antwort: Nilia_fnc_DB_ArsenalAntwort)
        private _id = str diag_tickTime;
        missionNamespace setVariable ["Nilia_DB_ArsenalAntwort", []];
        [_unit, _id, true] remoteExec ["Nilia_fnc_DB_ArsenalAnfrage", 2];
        private _bis = diag_tickTime + 5;
        waitUntil {
                uiSleep 0.1;
                ((missionNamespace getVariable ["Nilia_DB_ArsenalAntwort", []]) param [0, ""]) isEqualTo _id || { diag_tickTime > _bis }
        };
        private _antwort = missionNamespace getVariable ["Nilia_DB_ArsenalAntwort", []];
        if !((_antwort param [0, ""]) isEqualTo _id) then {
                _antwort = [_id, false, 0, false, false, []];
                systemChat "Keine Antwort von der Datenbank: Das Arsenal nutzt den zuletzt bekannten Rang und keine eigenen Items.";
        };
        _antwort params ["", "", "", "", ["_itemsOk", false], ["_zeilen", []]];

        //Rang aus dem Portal, außer er wurde an der Debug-Fahne von Hand gesetzt
        private _dbRang = [] call Nilia_fnc_Arsenal_RangAusDB;
        if (_dbRang >= 0 && { !(_unit getVariable ["Nilia_Rang_Debug", false]) }) then {
                _unit setVariable ["Nilia_Rang", _dbRang];
        };

        //Erstelle die Ausrüstung

        [_unit, _itemsOk, _zeilen] call Nilia_fnc_Arsenal_Playeritems;
        [_unit] call Nilia_fnc_Arsenal_RangundKlasse;
        [_unit] call Nilia_fnc_Arsenal_Basis_Compiled;

        private _inhalt = (_unit getVariable ["Nilia_SpielerItems", []]) + (_unit getVariable ["Nilia_RangKlassenItems", []]) + (_unit getVariable ["Nilia_AllgemeineItems", []]) + ["itemWatch"];

        //Entferne alle Items aus "Arsenal"

        [_unit, true] call ace_arsenal_fnc_removeVirtualItems; // Noch nicht getestet, ob wirklich funktioniert, wechsel der Klassen xD

        //Füge Spezifische Items ins Arsenal hinzu

        [_unit, _inhalt] call ace_arsenal_fnc_addVirtualItems;

        missionNamespace setVariable ["Nilia_Arsenal_LaedtBis", 0];

        //Öffne Arsenal auf Spieler

        [_unit, _unit] call ace_arsenal_fnc_openBox;

        //Debug Information!
        systemChat "Arsenal wurde geöffnet und neu berechnet!";

        //systemChat format ["Anzahl: %1 | Inhalt: %2", count _inhalt, _inhalt]; // DEBUG INFO FUNKTIONIERT!
};
