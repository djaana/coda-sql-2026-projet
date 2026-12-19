-- =====================================================================
-- Cinémas de Dijon - schéma
-- Exécuté par le vérificateur sur une base vide, dans le schéma public.
-- Pas de CREATE SCHEMA, pas de CREATE DATABASE.
-- =====================================================================
CREATE TABLE CINEMA (
  id INT PRIMARY KEY,
  nom VARCHAR(255) NOT NULL UNIQUE,
  adresse VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE SALLE (
  id INT PRIMARY KEY,
  id_cinema INT NOT NULL REFERENCES CINEMA(id),
  nom VARCHAR(255) NOT NULL,
  capacite INT NOT NULL CHECK (capacite > 0),
  UNIQUE (id_cinema, nom)
);

CREATE TABLE GENRE (
  id INT PRIMARY KEY,
  nom VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE FILM (
  id INT PRIMARY KEY,
  titre VARCHAR(255) NOT NULL UNIQUE,
  id_genre INT NOT NULL REFERENCES GENRE(id),
  duree INT NOT NULL CHECK (duree > 0),
  annee_sortie INT
);

CREATE TABLE SEANCE (
  id INT PRIMARY KEY,
  id_salle INT NOT NULL REFERENCES SALLE(id),
  id_film INT NOT NULL REFERENCES FILM(id),
  debut TIMESTAMP NOT NULL,
  prix DECIMAL(6, 2),
  places_vendues INT NOT NULL DEFAULT 0 CHECK (places_vendues >= 0)
);

-- ---------------------------------------------------------------------
-- Contrat imposé : ces trois vues, avec exactement ces noms de colonnes.
-- Le vérificateur calcule les résultats attendus à partir d'elles.
-- ---------------------------------------------------------------------
CREATE VIEW v_cinema AS
SELECT
  nom AS cinema
FROM
  CINEMA;

CREATE VIEW v_film AS
SELECT
  f.titre AS film,
  g.nom AS genre,
  f.duree AS duree_min
FROM
  FILM f
  JOIN GENRE g ON g.id = f.id_genre;

CREATE VIEW v_seance AS
SELECT
  c.nom AS cinema,
  s.nom AS salle,
  f.titre AS film,
  se.debut AS debut,
  s.capacite AS capacite,
  se.places_vendues AS places_vendues,
  se.prix AS prix
FROM
  SEANCE se
  JOIN SALLE s ON s.id = se.id_salle
  JOIN CINEMA c ON c.id = s.id_cinema
  JOIN FILM f ON f.id = se.id_film;