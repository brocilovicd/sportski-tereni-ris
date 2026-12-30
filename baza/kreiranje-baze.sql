-- =====================================================================
-- Portal za rezervaciju sportskih terena: kreiranje baze i test podaci
-- PAZNJA: skripta brise postojecu bazu ris_tereni i pravi je iz pocetka
-- =====================================================================

DROP DATABASE IF EXISTS ris_tereni;
CREATE DATABASE ris_tereni CHARACTER SET utf8mb4;
USE ris_tereni;

-- ---------------------------------------------------------------------
-- 1. SIFARNICI: tabele sa ponudjenim vrednostima
-- ---------------------------------------------------------------------

CREATE TABLE Uloga (
    idUloga INT AUTO_INCREMENT PRIMARY KEY,
    naziv   VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE Sport (
    idSport INT AUTO_INCREMENT PRIMARY KEY,
    naziv   VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Grad (
    idGrad INT AUTO_INCREMENT PRIMARY KEY,
    naziv  VARCHAR(50) NOT NULL UNIQUE
);

-- ---------------------------------------------------------------------
-- 2. KORISNICI: igraci, vlasnici i administrator su u istoj tabeli,
--    razlikuju se po ulozi
-- ---------------------------------------------------------------------

CREATE TABLE Korisnik (
    idKorisnik INT AUTO_INCREMENT PRIMARY KEY,
    ime        VARCHAR(50)  NOT NULL,
    prezime    VARCHAR(50)  NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    username   VARCHAR(50)  NOT NULL UNIQUE,
    password   VARCHAR(100) NOT NULL,            -- hes lozinke, nikad prava lozinka
    zabranaDo  DATE NULL,                        -- do kada ne sme da rezervise (NULL = sme)
    idUloga    INT NOT NULL,
    FOREIGN KEY (idUloga) REFERENCES Uloga(idUloga)
);

-- ---------------------------------------------------------------------
-- 3. TERENI i sve sto vlasnik unosi za teren
-- ---------------------------------------------------------------------

CREATE TABLE Teren (
    idTeren   INT AUTO_INCREMENT PRIMARY KEY,
    naziv     VARCHAR(100) NOT NULL,
    adresa    VARCHAR(150) NOT NULL,
    opis      VARCHAR(500),
    idSport   INT NOT NULL,
    idGrad    INT NOT NULL,
    idVlasnik INT NOT NULL,                      -- korisnik koji je vlasnik terena
    FOREIGN KEY (idSport)   REFERENCES Sport(idSport),
    FOREIGN KEY (idGrad)    REFERENCES Grad(idGrad),
    FOREIGN KEY (idVlasnik) REFERENCES Korisnik(idKorisnik)
);

CREATE TABLE Slika (
    idSlika INT AUTO_INCREMENT PRIMARY KEY,
    putanja VARCHAR(255) NOT NULL,               -- cuva se ime fajla, ne sama slika
    idTeren INT NOT NULL,
    FOREIGN KEY (idTeren) REFERENCES Teren(idTeren)
);

-- Radno vreme i cena zajedno: kog dana, od kada do kada i po kojoj ceni.
-- Ako za neki dan nema reda, teren tog dana ne radi.
CREATE TABLE Cenovnik (
    idCenovnik INT AUTO_INCREMENT PRIMARY KEY,
    dan        INT NOT NULL,                     -- 1 = ponedeljak ... 7 = nedelja
    vremeOd    TIME NOT NULL,
    vremeDo    TIME NOT NULL,
    cena       DOUBLE NOT NULL,                  -- cena po satu
    idTeren    INT NOT NULL,
    FOREIGN KEY (idTeren) REFERENCES Teren(idTeren),
    CHECK (dan BETWEEN 1 AND 7),
    CHECK (vremeOd < vremeDo),
    CHECK (cena > 0)
);

-- Termini koje je vlasnik zatvorio (odrzavanje, turnir...)
CREATE TABLE Blokada (
    idBlokada INT AUTO_INCREMENT PRIMARY KEY,
    datum     DATE NOT NULL,
    vremeOd   TIME NOT NULL,
    vremeDo   TIME NOT NULL,
    razlog    VARCHAR(200),
    idTeren   INT NOT NULL,
    FOREIGN KEY (idTeren) REFERENCES Teren(idTeren),
    CHECK (vremeOd < vremeDo)
);

-- ---------------------------------------------------------------------
-- 4. REZERVACIJE i ono sto nastaje oko njih
-- ---------------------------------------------------------------------

CREATE TABLE Rezervacija (
    idRezervacija   INT AUTO_INCREMENT PRIMARY KEY,
    datum           DATE NOT NULL,
    vremeOd         TIME NOT NULL,
    vremeDo         TIME NOT NULL,
    cena            DOUBLE NOT NULL,             -- ukupna cena u trenutku rezervacije
    status          VARCHAR(20) NOT NULL DEFAULT 'AKTIVNA',
    brojMesta       INT NOT NULL DEFAULT 0,      -- koliko saigraca fali (0 = zatvoren termin)
    podsetnikPoslat BOOLEAN NOT NULL DEFAULT FALSE,
    idTeren         INT NOT NULL,
    idKorisnik      INT NOT NULL,                -- igrac koji je rezervisao
    FOREIGN KEY (idTeren)    REFERENCES Teren(idTeren),
    FOREIGN KEY (idKorisnik) REFERENCES Korisnik(idKorisnik),
    CHECK (vremeOd < vremeDo),
    CHECK (brojMesta >= 0),
    CHECK (status IN ('AKTIVNA', 'OTKAZANA', 'ZAVRSENA', 'NEDOLAZAK'))
);

-- Igrac se prijavljuje da popuni mesto u tudjem otvorenom terminu
CREATE TABLE Prijava (
    idPrijava     INT AUTO_INCREMENT PRIMARY KEY,
    datumPrijave  DATE NOT NULL,
    status        VARCHAR(20) NOT NULL DEFAULT 'NA_CEKANJU',
    idRezervacija INT NOT NULL,
    idKorisnik    INT NOT NULL,                  -- igrac koji zeli da se pridruzi
    FOREIGN KEY (idRezervacija) REFERENCES Rezervacija(idRezervacija),
    FOREIGN KEY (idKorisnik)    REFERENCES Korisnik(idKorisnik),
    UNIQUE (idRezervacija, idKorisnik),          -- isti igrac samo jednom po terminu
    CHECK (status IN ('NA_CEKANJU', 'PRIHVACENA', 'ODBIJENA'))
);

-- Ocena se vezuje za rezervaciju, pa teren ocenjuje samo neko ko je igrao
CREATE TABLE Ocena (
    idOcena       INT AUTO_INCREMENT PRIMARY KEY,
    vrednost      INT NOT NULL,
    komentar      VARCHAR(500),
    datum         DATE NOT NULL,
    idRezervacija INT NOT NULL,
    idKorisnik    INT NOT NULL,                  -- igrac koji ocenjuje
    FOREIGN KEY (idRezervacija) REFERENCES Rezervacija(idRezervacija),
    FOREIGN KEY (idKorisnik)    REFERENCES Korisnik(idKorisnik),
    UNIQUE (idRezervacija, idKorisnik),          -- jedna ocena po igracu i terminu
    CHECK (vrednost BETWEEN 1 AND 5)
);

-- =====================================================================
-- TEST PODACI
-- =====================================================================

INSERT INTO Uloga (naziv) VALUES ('ADMIN'), ('VLASNIK'), ('IGRAC');
INSERT INTO Sport (naziv) VALUES ('Fudbal'), ('Tenis'), ('Košarka'), ('Odbojka');
INSERT INTO Grad  (naziv) VALUES ('Novi Sad'), ('Subotica'), ('Beograd');

-- Lozinka svih test korisnika je test123 (upisan je njen BCrypt hes)
INSERT INTO Korisnik (ime, prezime, email, username, password, idUloga) VALUES
('Admin',  'Admin',      'admin@test.rs',  'admin',  '$2a$10$nucq8qpigb948qhxIyMF8uV3S8fl54KMCPIsz9pz2s9akpTuoL8j6', 1),
('Marko',  'Petrović',   'marko@test.rs',  'marko',  '$2a$10$nucq8qpigb948qhxIyMF8uV3S8fl54KMCPIsz9pz2s9akpTuoL8j6', 2),
('Jelena', 'Nikolić',    'jelena@test.rs', 'jelena', '$2a$10$nucq8qpigb948qhxIyMF8uV3S8fl54KMCPIsz9pz2s9akpTuoL8j6', 2),
('Nikola', 'Jovanović',  'nikola@test.rs', 'nikola', '$2a$10$nucq8qpigb948qhxIyMF8uV3S8fl54KMCPIsz9pz2s9akpTuoL8j6', 3),
('Ana',    'Ilić',       'ana@test.rs',    'ana',    '$2a$10$nucq8qpigb948qhxIyMF8uV3S8fl54KMCPIsz9pz2s9akpTuoL8j6', 3),
('Stefan', 'Kovačević',  'stefan@test.rs', 'stefan', '$2a$10$nucq8qpigb948qhxIyMF8uV3S8fl54KMCPIsz9pz2s9akpTuoL8j6', 3);

INSERT INTO Teren (naziv, adresa, opis, idSport, idGrad, idVlasnik) VALUES
('Arena Liman',      'Narodnog fronta 10',  'Fudbalski teren sa veštačkom travom i reflektorima', 1, 1, 2),
('Teniski klub As',  'Sunčani kej 5',       'Teren sa šljakom, moguće iznajmljivanje reketa',     2, 1, 2),
('Hala Centar',      'Korzo 3',             'Zatvorena hala sa parketom i svlačionicama',         3, 2, 3),
('Odbojka na pesku', 'Ada Ciganlija bb',    'Teren na pesku pored jezera',                        4, 3, 3);

-- Radnim danima je pre 16h jeftinije, a vikendom vazi jedna cena ceo dan
INSERT INTO Cenovnik (idTeren, dan, vremeOd, vremeDo, cena) VALUES
(1, 1, '08:00', '16:00', 2400),
(1, 1, '16:00', '23:00', 3000),
(1, 2, '08:00', '16:00', 2400),
(1, 2, '16:00', '23:00', 3000),
(1, 3, '08:00', '16:00', 2400),
(1, 3, '16:00', '23:00', 3000),
(1, 4, '08:00', '16:00', 2400),
(1, 4, '16:00', '23:00', 3000),
(1, 5, '08:00', '16:00', 2400),
(1, 5, '16:00', '23:00', 3000),
(1, 6, '09:00', '22:00', 3000),
(1, 7, '09:00', '22:00', 3000),
(2, 1, '08:00', '16:00', 1200),
(2, 1, '16:00', '22:00', 1500),
(2, 2, '08:00', '16:00', 1200),
(2, 2, '16:00', '22:00', 1500),
(2, 3, '08:00', '16:00', 1200),
(2, 3, '16:00', '22:00', 1500),
(2, 4, '08:00', '16:00', 1200),
(2, 4, '16:00', '22:00', 1500),
(2, 5, '08:00', '16:00', 1200),
(2, 5, '16:00', '22:00', 1500),
(2, 6, '09:00', '20:00', 1500),
(2, 7, '09:00', '20:00', 1500),
(3, 1, '10:00', '16:00', 2000),
(3, 1, '16:00', '22:00', 2500),
(3, 2, '10:00', '16:00', 2000),
(3, 2, '16:00', '22:00', 2500),
(3, 3, '10:00', '16:00', 2000),
(3, 3, '16:00', '22:00', 2500),
(3, 4, '10:00', '16:00', 2000),
(3, 4, '16:00', '22:00', 2500),
(3, 5, '10:00', '16:00', 2000),
(3, 5, '16:00', '22:00', 2500),
(3, 6, '10:00', '20:00', 2500),
(3, 7, '10:00', '20:00', 2500),
(4, 1, '09:00', '16:00', 1800),
(4, 1, '16:00', '22:00', 2200),
(4, 2, '09:00', '16:00', 1800),
(4, 2, '16:00', '22:00', 2200),
(4, 3, '09:00', '16:00', 1800),
(4, 3, '16:00', '22:00', 2200),
(4, 4, '09:00', '16:00', 1800),
(4, 4, '16:00', '22:00', 2200),
(4, 5, '09:00', '16:00', 1800),
(4, 5, '16:00', '22:00', 2200),
(4, 6, '10:00', '20:00', 2200),
(4, 7, '10:00', '20:00', 2200);

INSERT INTO Blokada (datum, vremeOd, vremeDo, razlog, idTeren) VALUES
('2027-01-19', '08:00', '16:00', 'Održavanje trave', 1);

INSERT INTO Rezervacija (datum, vremeOd, vremeDo, cena, status, brojMesta, idTeren, idKorisnik) VALUES
('2026-12-19', '18:00', '20:00', 6000, 'ZAVRSENA',  0, 1, 4),
('2026-12-14', '10:00', '11:00', 1200, 'ZAVRSENA',  0, 2, 5),
('2026-12-17', '17:00', '19:00', 5000, 'NEDOLAZAK', 0, 3, 6),
('2027-01-15', '18:00', '20:00', 6000, 'AKTIVNA',   3, 1, 4),
('2027-01-16', '10:00', '12:00', 3000, 'AKTIVNA',   0, 2, 5),
('2027-01-18', '17:00', '18:00', 2200, 'OTKAZANA',  0, 4, 6),
('2027-01-20', '19:00', '21:00', 5000, 'AKTIVNA',   0, 3, 4);

INSERT INTO Prijava (datumPrijave, status, idRezervacija, idKorisnik) VALUES
('2026-12-24', 'PRIHVACENA', 4, 5),
('2026-12-25', 'NA_CEKANJU', 4, 6);

INSERT INTO Ocena (vrednost, komentar, datum, idRezervacija, idKorisnik) VALUES
(5, 'Odličan teren, dobro osvetljenje.', '2026-12-20', 1, 4),
(4, 'Sve u redu, malo tesna svlačionica.', '2026-12-15', 2, 5);

-- Provera: treba da se prikazu 4 terena
SELECT t.idTeren, t.naziv, s.naziv AS sport, g.naziv AS grad
FROM Teren t
JOIN Sport s ON t.idSport = s.idSport
JOIN Grad g ON t.idGrad = g.idGrad
ORDER BY t.idTeren;
