-- Tabelle FutterArten erstellen.
DROP TABLE IF EXISTS FutterArten;
CREATE TABLE FutterArten (
FutterArtID INTEGER,
FutterArt VARCHAR (60),
TS_Create DATE,
TS_Modify DATE,
PRIMARY KEY (FutterArtID AUTOINCREMENT)
);

-- Tabelle Gattungen erstellen.
DROP TABLE IF EXISTS Gattungen;
CREATE TABLE Gattungen (
GattungsID INTEGER,
Gattung VARCHAR (60),
Gattungsinfos VARCHAR (500),
TS_Create DATE,
PRIMARY KEY (GattungsID AUTOINCREMENT)
);

-- Tabelle Gebäude erstellen.
DROP TABLE IF EXISTS Gebäude;
CREATE TABLE Gebäude (
GebäudeID INTEGER,
Baujahr INTEGER,
Anzahl_Etagen INTEGER,
Position VARCHAR (60),
TS_Create DATE,
TS_Modify DATE,
PRIMARY KEY (GebäudeID AUTOINCREMENT)
);

-- Tabelle GehegeArt erstellen.
DROP TABLE IF EXISTS GehegeArt;
CREATE TABLE GehegeArt (
GehegeArtID INTEGER,
GehegeArt VARCHAR (60),
TS_Create DATE,
PRIMARY KEY (GehegeArtID AUTOINCREMENT)
);

-- Tabelle Mahlzeiten erstellen.
DROP TABLE IF EXISTS Mahlzeiten;
CREATE TABLE Mahlzeiten (
MahlzeitID INTEGER,
MahlzeitName VARCHAR (60),
Mahlzeitart VARCHAR (60),
TS_Create DATE,
TS_Modify DATE,
PRIMARY KEY (MahlzeitID AUTOINCREMENT)
);

-- Tabelle Medikamente erstellen.
DROP TABLE IF EXISTS Medikamente;
CREATE TABLE Medikamente (
MedikamentID INTEGER,
Art VARCHAR (60),
Wirkstoff VARCHAR (60),
Handelsname VARCHAR (60),
TS_Create DATE,
TS_Modify DATE,
PRIMARY KEY (MedikamentID AUTOINCREMENT)
);

-- Tabelle Ref_Anrede erstellen.
DROP TABLE IF EXISTS Ref_Anrede;
CREATE TABLE Ref_Anrede (
AnredeID INTEGER,
Anrede VARCHAR (4),
PRIMARY KEY (AnredeID AUTOINCREMENT)
);

-- Tabelle Ref_EinheitenFuttermenge erstellen.
DROP TABLE IF EXISTS Ref_EinheitenFuttermenge;
CREATE TABLE Ref_EinheitenFuttermenge (
EinheitFuttermengeID INTEGER,
EinheitFuttermenge VARCHAR (15),
PRIMARY KEY (EinheitFuttermengeID AUTOINCREMENT)
);

-- Tabelle Ref_EinheitenGewicht erstellen.
DROP TABLE IF EXISTS Ref_EinheitenGewicht;
CREATE TABLE Ref_EinheitenGewicht (
EinheitenGewichtID INTEGER,
EinheitGewicht VARCHAR (15),
PRIMARY KEY (EinheitenGewichtID AUTOINCREMENT)
);

-- Tabelle Ref_EinheitenGrößeGehege erstellen.
DROP TABLE IF EXISTS Ref_EinheitenGrößeGehege;
CREATE TABLE Ref_EinheitenGrößeGehege (
EinheitenGrößeGehegeID INTEGER,
EinheitenGrößeGehege VARCHAR (15),
PRIMARY KEY (EinheitenGrößeGehegeID AUTOINCREMENT)
);

-- Tabelle Ref_EinheitenGrößeTiere erstellen.
DROP TABLE IF EXISTS Ref_EinheitenGrößeTiere;
CREATE TABLE Ref_EinheitenGrößeTiere (
EinheitenGrößeTiereID INTEGER,
EinheitGrößeTier VARCHAR (15),
PRIMARY KEY (EinheitenGrößeTiereID AUTOINCREMENT)
);

-- Tabelle Ref_GeschlechtMitarbeiter erstellen.
DROP TABLE IF EXISTS Ref_GeschlechtMitarbeiter;
CREATE TABLE Ref_GeschlechtMitarbeiter (
GeschlechtMitarbeiterID INTEGER,
GeschlechtMitarbeiter VARCHAR (15),
PRIMARY KEY (GeschlechtMitarbeiterID AUTOINCREMENT)
);

-- Tabelle Ref_GeschlechtTier erstellen.
DROP TABLE IF EXISTS Ref_GeschlechtTier;
CREATE TABLE Ref_GeschlechtTier (
GeschlechtTierID INTEGER,
GeschlechtTier VARCHAR (15),
PRIMARY KEY (GeschlechtTierID AUTOINCREMENT)
);

-- Tabelle Ref_Land erstellen.
DROP TABLE IF EXISTS Ref_Land;
CREATE TABLE Ref_Land (
LandID INTEGER,
Land VARCHAR (60),
PRIMARY KEY (LandID AUTOINCREMENT)
);

-- Tabelle Ref_MwSt erstellen.
DROP TABLE IF EXISTS Ref_MwSt;
CREATE TABLE Ref_MwSt (
MwStID INTEGER,
MwSt_Satz DECIMAL (2,2),
PRIMARY KEY (MwStID AUTOINCREMENT)
);

-- Tabelle Ref_PLZOrt erstellen.
DROP TABLE IF EXISTS Ref_PLZOrt;
CREATE TABLE Ref_PLZOrt (
PLZOrtID INTEGER,
PLZ VARCHAR (15),
Ort VARCHAR (60),
Ortsteil_1 VARCHAR (60),
Ortsteil_2 VARCHAR (60),
PRIMARY KEY (PLZOrtID AUTOINCREMENT)
);

-- Tabelle Ref_Titel erstellen.
DROP TABLE IF EXISTS Ref_Titel;
CREATE TABLE Ref_Titel (
TitelID INTEGER,
Titel VARCHAR (15),
PRIMARY KEY (TitelID AUTOINCREMENT)
);

-- Tabelle Ref_Vertretungsgrund erstellen.
DROP TABLE IF EXISTS Ref_Vertretungsgrund;
CREATE TABLE Ref_Vertretungsgrund (
VertretungsgrundID INTEGER,
Vertretungsgrund VARCHAR (60),
PRIMARY KEY (VertretungsgrundID AUTOINCREMENT)
);

-- Tabelle Ref_Währungen erstellen.
DROP TABLE IF EXISTS Ref_Währungen;
CREATE TABLE Ref_Währungen (
WährungenID INTEGER,
Währung VARCHAR (30),
PRIMARY KEY (WährungenID AUTOINCREMENT)
);

-- Tabelle Rundwege erstellen.
DROP TABLE IF EXISTS Rundwege;
CREATE TABLE Rundwege (
RundwegID INTEGER,
Barrierefrei INTEGER,
RundwegsFarbe VARCHAR (60),
Beschreibung VARCHAR (500),
TS_Create DATE,
TS_Modify DATE,
PRIMARY KEY (RundwegID AUTOINCREMENT)
);

-- Tabelle Stationen erstellen.
DROP TABLE IF EXISTS Stationen;
CREATE TABLE Stationen (
StationID INTEGER,
StationName VARCHAR (60),
StationArt VARCHAR (60),
Stadt VARCHAR (60),
Land VARCHAR (60),
TS_Create DATE,
TS_Modify DATE,
PRIMARY KEY (StationID AUTOINCREMENT)
);

-- Tabelle VerbundeneZoo erstellen.
DROP TABLE IF EXISTS VerbundeneZoo;
CREATE TABLE VerbundeneZoo (
VerbundeneID INTEGER,
Anrede VARCHAR (4),
Titel VARCHAR (15),
Vorname VARCHAR (60),
Nachname VARCHAR (60),
Straße VARCHAR (60),
Hausnummer VARCHAR (60),
PLZ VARCHAR (15),
Ort VARCHAR (60),
Land VARCHAR (60),
Geburtsdatum DATE,
Telefonnummer_Festnetz VARCHAR (30),
Telefonnummer_Mobil VARCHAR (30),
Faxnummer VARCHAR (30),
E_Mail VARCHAR (60),
Bemerkung VARCHAR (500),
PRIMARY KEY (VerbundeneID AUTOINCREMENT)
);

-- Tabelle Ansprechpartner erstellen.
DROP TABLE IF EXISTS Ansprechpartner;
CREATE TABLE Ansprechpartner (
AnsprechpartnerID INTEGER,
VerbundeneIDLieferant_A INTEGER,
Vorname VARCHAR (60),
Nachname VARCHAR (60),
Telefonnummer VARCHAR (30),
E_Mail VARCHAR (60),
von DATE,
bis DATE,
TS_Create DATE,
FOREIGN KEY (VerbundeneIDLieferant_A) REFERENCES Lieferanten(VerbundeneIDLieferant),
PRIMARY KEY (AnsprechpartnerID AUTOINCREMENT)
);

-- Tabelle Etagen erstellen.
DROP TABLE IF EXISTS Etagen;
CREATE TABLE Etagen (
EtageID INTEGER,
GebäudeID INTEGER,
EtagenNummer VARCHAR (30),
TS_Create DATE,
FOREIGN KEY (GebäudeID) REFERENCES Gebäude(GebäudeID),
PRIMARY KEY (EtageID AUTOINCREMENT)
);

-- Tabelle Futter erstellen.
DROP TABLE IF EXISTS Futter;
CREATE TABLE Futter (
FutterID INTEGER,
FutterArtID INTEGER,
FutterName VARCHAR (60),
MeldeBestand DECIMAL (10,2),
TS_Create DATE,
TS_Modify DATE,
FOREIGN KEY (FutterArtID) REFERENCES FutterArten(FutterArtID),
PRIMARY KEY (FutterID AUTOINCREMENT)
);

-- Tabelle FutterBestellungen erstellen.
DROP TABLE IF EXISTS FutterBestellungen;
CREATE TABLE FutterBestellungen (
FutterBestellungID INTEGER,
VerbundeneIDLieferant_F INTEGER,
Auftragsdatum DATE,
RabattLieferant DECIMAL (2,2),
TS_Create DATE,
FOREIGN KEY (VerbundeneIDLieferant_F) REFERENCES Lieferanten(VerbundeneIDLieferant),
PRIMARY KEY (FutterBestellungID AUTOINCREMENT)
);

-- Tabelle FutterLager erstellen.
DROP TABLE IF EXISTS FutterLager;
CREATE TABLE FutterLager (
FutterLagerID INTEGER,
GebäudeID INTEGER,
Lagername VARCHAR (60),
Größe DECIMAL (10,2),
GrößenEinheit VARCHAR (15),
TS_Create DATE,
TS_Modify DATE,
FOREIGN KEY (GebäudeID) REFERENCES Gebäude(GebäudeID),
PRIMARY KEY (FutterLagerID AUTOINCREMENT)
);

-- Tabelle Gehege erstellen.
DROP TABLE IF EXISTS Gehege;
CREATE TABLE Gehege (
GehegeID INTEGER,
GehegeArtID INTEGER,
GehegeName VARCHAR (60),
Baujahr INTEGER,
Größe DECIMAL (10,2),
Einheit VARCHAR (15),
TS_Create DATE,
TS_Modify DATE,
Bemerkung VARCHAR (500),
FOREIGN KEY (GehegeArtID) REFERENCES GehegeArt(GehegeArtID),
PRIMARY KEY (GehegeID AUTOINCREMENT)
);

-- Tabelle Lieferanten erstellen.
DROP TABLE IF EXISTS Lieferanten;
CREATE TABLE Lieferanten (
VerbundeneIDLieferant INTEGER,
Firmenname VARCHAR (60),
tätig_seit DATE,
BIC VARCHAR (30),
IBAN VARCHAR (30),
Umsatzsteuer_Nr VARCHAR (30),
Bemerkung VARCHAR (500),
TS_Create DATE,
TS_Modify DATE,
FOREIGN KEY (VerbundeneIDLieferant) REFERENCES VerbundeneZoo(VerbundeneID),
PRIMARY KEY (VerbundeneIDLieferant AUTOINCREMENT)
);

-- Tabelle Mitarbeiter erstellen.
DROP TABLE IF EXISTS Mitarbeiter;
CREATE TABLE Mitarbeiter (
VerbundeneIDMitarbeiter INTEGER,
Geschlecht VARCHAR (15),
tätig_seit DATE,
Geburtsdatum DATE,
Geburtsort VARCHAR (60),
Nationalität VARCHAR (60),
soz_Status VARCHAR (60),
Lohnsteuerklasse VARCHAR (15),
Jobtitel VARCHAR (60),
Bemerkung VARCHAR (500),
TS_create DATE,
TS_modify DATE,
FOREIGN KEY (VerbundeneIDMitarbeiter) REFERENCES VerbundeneZoo(VerbundeneID),
PRIMARY KEY (VerbundeneIDMitarbeiter AUTOINCREMENT)
);

-- Tabelle TierArten erstellen.
DROP TABLE IF EXISTS TierArten;
CREATE TABLE TierArten (
TierArtID INTEGER,
GattungsID INTEGER,
TierArtName VARCHAR (60),
Lebensraum VARCHAR (60),
Verhaltensweisen VARCHAR (60),
Abstammung VARCHAR (60),
TS_Create DATE,
FOREIGN KEY (GattungsID) REFERENCES Gattungen(GattungsID),
PRIMARY KEY (TierArtID AUTOINCREMENT)
);

-- Tabelle TierÄrzte erstellen.
DROP TABLE IF EXISTS TierÄrzte;
CREATE TABLE TierÄrzte (
VerbundeneIDTierArzt INTEGER,
NameDerPraxis VARCHAR (60),
tätig_seit DATE,
Bemerkung VARCHAR (500),
BIC VARCHAR (30),
IBAN VARCHAR (30),
TS_Create DATE,
TS_Modify DATE,
FOREIGN KEY (VerbundeneIDTierArzt) REFERENCES VerbundeneZoo(VerbundeneID),
PRIMARY KEY (VerbundeneIDTierArzt AUTOINCREMENT)
);

-- Tabelle EtagenGehege erstellen.
DROP TABLE IF EXISTS EtagenGehege;
CREATE TABLE EtagenGehege (
EtagenGehegeID INTEGER,
EtageID INTEGER,
GehegeID INTEGER,
TS_Create DATE,
FOREIGN KEY (EtageID) REFERENCES Etagen(EtageID),
FOREIGN KEY (GehegeID) REFERENCES Gehege(GehegeID),
PRIMARY KEY (EtagenGehegeID AUTOINCREMENT)
);

-- Tabelle Fuetterungen erstellen.
DROP TABLE IF EXISTS Fuetterungen;
CREATE TABLE Fuetterungen (
FuetterungID INTEGER,
TierExemplarID INTEGER,
MahlzeitID INTEGER,
Datum DATE,
Uhrzeit VARCHAR (15),
Durchgeführt INTEGER,
Bemerkung VARCHAR (500),
TS_Create DATE,
TS_Modify DATE,
FOREIGN KEY (TierExemplarID) REFERENCES TierExemplare(TierExemplarID),
FOREIGN KEY (MahlzeitID) REFERENCES Mahlzeiten(MahlzeitID),
PRIMARY KEY (FuetterungID AUTOINCREMENT)
);

-- Tabelle FutterBestellungPositionen erstellen.
DROP TABLE IF EXISTS FutterBestellungPositionen;
CREATE TABLE FutterBestellungPositionen (
FutterBestellungPositionID INTEGER,
FutterID INTEGER,
FutterBestellungID INTEGER,
RabattFutter DECIMAL (2,2),
Menge DECIMAL (10,2),
MengeEinheit VARCHAR (15),
PreisFutter DECIMAL (10,2),
Währung VARCHAR (30),
FOREIGN KEY (FutterID) REFERENCES Futter(FutterID),
FOREIGN KEY (FutterBestellungID) REFERENCES FutterBestellungen(FutterBestellungID),
PRIMARY KEY (FutterBestellungPositionID AUTOINCREMENT)
);

-- Tabelle FutterLagerFutter erstellen.
DROP TABLE IF EXISTS FutterLagerFutter;
CREATE TABLE FutterLagerFutter (
FutterLagerFutterID INTEGER,
FutterLagerID INTEGER,
FutterID INTEGER,
Datum DATE,
Uhrzeit VARCHAR (15),
ZugangAbgang DECIMAL (10,2),
ZugangAbgangEinheit VARCHAR (15),
FOREIGN KEY (FutterLagerID) REFERENCES FutterLager(FutterLagerID),
FOREIGN KEY (FutterID) REFERENCES Futter(FutterID),
PRIMARY KEY (FutterLagerFutterID AUTOINCREMENT)
);

-- Tabelle KrankenGeschichte erstellen.
DROP TABLE IF EXISTS KrankenGeschichte;
CREATE TABLE KrankenGeschichte (
KrankenGeschichteID INTEGER,
TierExemplarID INTEGER,
VerbundeneIDTierArzt_K INTEGER,
BehandlungsGrund VARCHAR (60),
BehandlungsDatum DATE,
MeldepflchtigeKrankheit INTEGER,
Befund VARCHAR (500),
Behandlung VARCHAR (60),
Bemerkungen VARCHAR (500),
TS_Create DATE,
FOREIGN KEY (TierExemplarID) REFERENCES TierExemplare(TierExemplarID),
FOREIGN KEY (VerbundeneIDTierArzt_K) REFERENCES TierÄrzte(VerbundeneIDTierArzt),
PRIMARY KEY (KrankenGeschichteID AUTOINCREMENT)
);

-- Tabelle KrankenGeschichteMedikamente erstellen.
DROP TABLE IF EXISTS KrankenGeschichteMedikamente;
CREATE TABLE KrankenGeschichteMedikamente (
KrankenGeschichteMedikamenteID INTEGER,
KrankenGeschichteID INTEGER,
MedikamentID INTEGER,
AnzahlDosen INTEGER,
Menge DECIMAL (10,2),
Einheit VARCHAR (15),
TS_Create DATE,
FOREIGN KEY (KrankenGeschichteID) REFERENCES KrankenGeschichte(KrankenGeschichteID),
FOREIGN KEY (MedikamentID) REFERENCES Medikamente(MedikamentID),
PRIMARY KEY (KrankenGeschichteMedikamenteID AUTOINCREMENT)
);

-- Tabelle MahlzeitZutaten erstellen.
DROP TABLE IF EXISTS MahlzeitZutaten;
CREATE TABLE MahlzeitZutaten (
MahlzeitZutatID INTEGER,
MahlzeitID INTEGER,
FutterID INTEGER,
Menge DECIMAL (10,2),
MengeEinheit VARCHAR (15),
TS_Create DATE,
TS_Modify DATE,
FOREIGN KEY (MahlzeitID) REFERENCES Mahlzeiten(MahlzeitID),
FOREIGN KEY (FutterID) REFERENCES Futter(FutterID),
PRIMARY KEY (MahlzeitZutatID AUTOINCREMENT)
);

-- Tabelle MitarbeiterVertretung erstellen.
DROP TABLE IF EXISTS MitarbeiterVertretung;
CREATE TABLE MitarbeiterVertretung (
MitarbeiterVertretungsID INTEGER,
VerbundeneIDMitarbeiter_vertreter INTEGER,
VerbundeneIDMitarbeiter_vertretener INTEGER,
von DATE,
bis DATE,
Vertretungsgrund VARCHAR (60),
TS_Create DATE,
FOREIGN KEY (VerbundeneIDMitarbeiter_vertreter) REFERENCES Mitarbeiter(VerbundeneIDMitarbeiter),
FOREIGN KEY (VerbundeneIDMitarbeiter_vertretener) REFERENCES Mitarbeiter(VerbundeneIDMitarbeiter),
PRIMARY KEY (MitarbeiterVertretungsID AUTOINCREMENT)
);

-- Tabelle Strecke erstellen.
DROP TABLE IF EXISTS Strecke;
CREATE TABLE Strecke (
StreckeID INTEGER,
GehegeID_Start INTEGER,
GehegeID_Ende INTEGER,
Distanz DECIMAL (10,2),
DistanzEinheit VARCHAR (15),
Gehdauer DECIMAL (10,2),
GehdauerEinheit VARCHAR (15),
TS_Create DATE,
TS_Modify DATE,
FOREIGN KEY (GehegeID_Start) REFERENCES Gehege(GehegeID),
FOREIGN KEY (GehegeID_Ende) REFERENCES Gehege(GehegeID),
PRIMARY KEY (StreckeID AUTOINCREMENT)
);

-- Tabelle TierArtPflege erstellen.
DROP TABLE IF EXISTS TierArtPflege;
CREATE TABLE TierArtPflege (
TierArtPflegeID INTEGER,
VerbundeneIDMitarbeiter_TA INTEGER,
TierArtID INTEGER,
TS_Create DATE,
FOREIGN KEY (VerbundeneIDMitarbeiter_TA) REFERENCES Mitarbeiter(VerbundeneIDMitarbeiter),
FOREIGN KEY (TierArtID) REFERENCES TierArten(TierArtID),
PRIMARY KEY (TierArtPflegeID AUTOINCREMENT)
);

-- Tabelle TierArtenVerwandtschaft erstellen.
DROP TABLE IF EXISTS TierArtenVerwandtschaft;
CREATE TABLE TierArtenVerwandtschaft (
TierArtenVerwandtschaftID INTEGER,
TierArtID_1 INTEGER,
TierArtID_2 INTEGER,
TS_Create DATE,
FOREIGN KEY (TierArtID_1) REFERENCES TierArten(TierArtID),
FOREIGN KEY (TierArtID_2) REFERENCES TierArten(TierArtID),
PRIMARY KEY (TierArtenVerwandtschaftID AUTOINCREMENT)
);

-- Tabelle TierArztVertretung erstellen.
DROP TABLE IF EXISTS TierArztVertretung;
CREATE TABLE TierArztVertretung (
TierArztVertretungsID INTEGER,
VerbundeneIDTierArzt_vertreter INTEGER,
VerbundeneIDTierArzt_vertretener INTEGER,
von DATE,
bis DATE,
Vertretungsgrund VARCHAR (60),
TS_Create DATE,
FOREIGN KEY (VerbundeneIDTierArzt_vertreter) REFERENCES TierÄrzte(VerbundeneIDTierArzt),
FOREIGN KEY (VerbundeneIDTierArzt_vertretener) REFERENCES TierÄrzte(VerbundeneIDTierArzt),
PRIMARY KEY (TierArztVertretungsID AUTOINCREMENT)
);

-- Tabelle TierPflege erstellen.
DROP TABLE IF EXISTS TierPflege;
CREATE TABLE TierPflege (
TierPflegeID INTEGER,
VerbundeneIDMitarbeiter_T INTEGER,
TierExemplarID INTEGER,
Vertrauensniveau VARCHAR (60),
TS_Create DATE,
TS_Modify DATE,
FOREIGN KEY (VerbundeneIDMitarbeiter_T) REFERENCES Mitarbeiter(VerbundeneIDMitarbeiter),
FOREIGN KEY (TierExemplarID) REFERENCES TierExemplare(TierExemplarID),
PRIMARY KEY (TierPflegeID AUTOINCREMENT)
);

-- Tabelle TierenLebenslauf erstellen.
DROP TABLE IF EXISTS TierenLebenslauf;
CREATE TABLE TierenLebenslauf (
LebenslaufID INTEGER,
StationID INTEGER,
TierExemplarID INTEGER,
von DATE,
bis DATE,
Bemerkungen VARCHAR (500),
TS_Create DATE,
FOREIGN KEY (StationID) REFERENCES Stationen(StationID),
FOREIGN KEY (TierExemplarID) REFERENCES TierExemplare(TierExemplarID),
PRIMARY KEY (LebenslaufID AUTOINCREMENT)
);

-- Tabelle Unterbringung erstellen.
DROP TABLE IF EXISTS Unterbringung;
CREATE TABLE Unterbringung (
Unterbringung INTEGER,
GehegeID INTEGER,
TierExemplarID INTEGER,
UnterbringungsArt VARCHAR (60),
Datum_von DATE,
Datum_bis DATE,
Uhrzeit_von VARCHAR (30),
Uhrzeit_bis VARCHAR (30),
TS_Create DATE,
FOREIGN KEY (GehegeID) REFERENCES Gehege(GehegeID),
FOREIGN KEY (TierExemplarID) REFERENCES TierExemplare(TierExemplarID),
PRIMARY KEY (Unterbringung AUTOINCREMENT)
);

-- Tabelle Unvertraeglichkeit erstellen.
DROP TABLE IF EXISTS Unvertraeglichkeit;
CREATE TABLE Unvertraeglichkeit (
UnvertraeglichkeitID INTEGER,
TierExemplarID_1 INTEGER,
TierExemplarID_2 INTEGER,
TS_Create DATE,
Bemerkungen VARCHAR (500),
von DATE,
bis DATE,
FOREIGN KEY (TierExemplarID_1) REFERENCES TierExemplare(TierExemplarID),
FOREIGN KEY (TierExemplarID_2) REFERENCES TierExemplare(TierExemplarID),
PRIMARY KEY (UnvertraeglichkeitID AUTOINCREMENT)
);

-- Tabelle TierExemplare erstellen.
DROP TABLE IF EXISTS TierExemplare;
CREATE TABLE TierExemplare (
TierExemplarID INTEGER,
TierArtID INTEGER,
TierExemplarID_Vater INTEGER,
TierExemplarID_Mutter INTEGER,
Tiername VARCHAR (60),
Größe DECIMAL (10,2),
GrößeEinheit VARCHAR (15),
Gewicht DECIMAL (10,2),
GewichtsEinheit VARCHAR (15),
Geburtsdatum DATE,
Sterbedatum DATE,
Herkunft VARCHAR (60),
im_Zoo_seit DATE,
im_Zoo_geboren DATE,
Bemerkungen VARCHAR (500),
Geschlecht VARCHAR (15),
TS_create DATE,
TS_modify DATE,
FOREIGN KEY (TierArtID) REFERENCES TierArten(TierArtID),
FOREIGN KEY (TierExemplarID_Vater) REFERENCES TierExemplare(TierExemplarID),
FOREIGN KEY (TierExemplarID_Mutter) REFERENCES TierExemplare(TierExemplarID),
PRIMARY KEY (TierExemplarID AUTOINCREMENT)
);

-- Tabelle StreckeRundweg erstellen.
DROP TABLE IF EXISTS StreckeRundweg;
CREATE TABLE StreckeRundweg (
StreckeRundwegID INTEGER,
RundwegID INTEGER,
StreckeID INTEGER,
StreckeID_Vorgänger INTEGER,
StreckeID_Nachfolger INTEGER,
FOREIGN KEY (RundwegID) REFERENCES Rundwege(RundwegID),
FOREIGN KEY (StreckeID) REFERENCES Strecke(StreckeID),
FOREIGN KEY (StreckeID_Vorgänger) REFERENCES Strecke(StreckeID),
FOREIGN KEY (StreckeID_Nachfolger) REFERENCES Strecke(StreckeID),
PRIMARY KEY (StreckeRundwegID AUTOINCREMENT)
);

-- Tabelle Ref_JaNein erstellen.
DROP TABLE IF EXISTS Ref_JaNein;
CREATE TABLE Ref_JaNein (
AntwortID INTEGER,
Antwort VARCHAR (10),
PRIMARY KEY (AnwortID AUTOINCREMENT)
);
