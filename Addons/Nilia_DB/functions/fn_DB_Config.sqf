//
//	Author: [EuDef] Nilia
//
//	Description:
//		Zentrale Einstellungen der Datenbank-Anbindung. Läuft als preInit auf Server und Clients,
//		alle Nilia_DB- und Arsenal-Funktionen lesen nur diese Variablen.
//		Hier und nur hier ändern.
//
//	Returns:
//		nichts
//

// Tabellen-Präfix: alle Tabellen heißen <Präfix><Name>, z. B. EuDef_Nutzer, EuDef_Arsenal_Spieler
Nilia_DB_Prefix = "EuDef_";

// Name der Datenbank aus der extdb3-conf.ini ([Database]) und Name des SQL-Protokolls
Nilia_DB_Datenbank = "Database";
Nilia_DB_Protokoll = "SQL_PROTOCOL";

// Waffenklassen aus der Datenbank: [Waffenklasse im Script (Nilia_Waffenklasse, Ordner unter Klassen),
// Tabelle ohne Präfix und ohne "Arsenal_"]. Tabelle ist dann <Präfix>Arsenal_<Tabelle>, z. B. EuDef_Arsenal_Standard.
// Neue Waffenklasse = neue Zeile hier (und Tabelle in der Datenbank).
Nilia_DB_Waffenklassen = [
	["Keine", "Allgemein"],
	["Standard", "Standard"],
	["Kompakt1", "Kompakt1"],
	["Kompakt2", "Kompakt2"],
	["DMR", "DMR"],
	["Sniper", "Sniper"],
	["MG", "MG"],
	["LAT", "LAT"],
	["ULG", "ULG"],
	["PA", "PA"]
];
