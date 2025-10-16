--TODO: automatize import of Wertebereiche_PLZort and Wertebereiche_land
--nur nach der Importierung der Tabelle 'Wertebereiche_PLZort' ausfuehren! Separator: 'Tab'
--falsche Spaltenbenennung im csv (Ortstteil1, Ortstteil2), Ortstteil2 immer NULL, Ortstteil1 manchmal NULL
--DELETE FROM Ref_PLZOrt
--INSERT INTO Ref_PLZOrt (PLZ, Ort, Ortsteil_1, Ortsteil_2)
--SELECT PLZ, Ort, Ortstteil1, Ortstteil2 FROM Wertebereiche_PLZort;
--DROP TABLE Wertebereiche_PLZort;

--PLZ cleaning: some PLZ's start with 0 which gets dropped
--UPDATE Ref_PLZOrt SET PLZ = '0' || PLZ  WHERE length(PLZ)=4;


--nur nach der Importierung der Tabelle 'Wertebereiche_land' ausfuehren! Separator: ';'
--DELETE FROM Ref_Land
--INSERT INTO Ref_Land (Land)
--SELECT Land FROM Wertebereiche_land;
--DROP TABLE Wertebereiche_land;

--DELETE FROM Ref_GeschlechtTier
--INSERT INTO Ref_GeschlechtTier (GeschlechtTier)
--VALUES ('männlich'), ('weiblich'), ('zwitter');

--DELETE FROM Ref_GeschlechtMitarbeiter
--INSERT INTO Ref_GeschlechtMitarbeiter (GeschlechtMitarbeiter)
--VALUES ('männlich'), ('weiblich');

--DELETE FROM Ref_JaNein
--INSERT INTO Ref_JaNein (Antwort)
--VALUES ('Ja'), ('Nein');

--DELETE FROM Ref_MwSt
--INSERT INTO Ref_MwSt (MwSt_Satz)
--VALUES (19), (7);

--DELETE FROM Ref_Vertretungsgrund
--INSERT INTO Ref_Vertretungsgrund (Vertretungsgrund)
--VALUES ('Krankheit'), ('Urlaub'), ('Schwangerschaft'), ('Fortbildung'), ('Sonstige');

--DELETE FROM Ref_Titel
--INSERT INTO Ref_Titel (Titel)
--VALUES ('Dr.'), ('Dr. med.'), ('Prof.'), ('Prof. Dr.');

--DELETE FROM Ref_Anrede
--INSERT INTO Ref_Anrede (Anrede)
--VALUES ('Herr'), ('Frau');


--DELETE FROM Ref_Währungen
--INSERT INTO Ref_Währungen (Währung)
--VALUES ('Euro'), ('US-Dollar'), ('Australischer Dollar'), ('Pfund Sterling');

--DELETE FROM Ref_EinheitenGrößeGehege
--INSERT INTO Ref_EinheitenGrößeGehege (EinheitenGrößeGehege)
--VALUES ('m2'), ('m3');

--DELETE FROM Ref_EinheitenFuttermenge;
--INSERT INTO Ref_EinheitenFuttermenge (EinheitFuttermenge)
--VALUES ('Ballen'), ('Rollen'), ('Stück'), ('Sack'), ('kg'), ('g');

--DELETE FROM Ref_EinheitenGewicht;
--INSERT INTO Ref_EinheitenGewicht (EinheitGewicht)
--VALUES ('t'), ('kg'), ('g');

--DELETE FROM Ref_EinheitenGewicht;
--INSERT INTO Ref_EinheitenGrößeTiere (EinheitGrößeTier)
--VALUES ('m'), ('cm'), ('mm');

