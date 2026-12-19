-- =====================================================================
-- Cinémas de Dijon - contre-exemples
-- Chaque bloc commence par une ligne :
--     -- @refuse <libellé>    l'instruction doit être refusée par une contrainte
--     -- @accepte <libellé>   l'instruction doit être acceptée
-- Le vérificateur exécute chaque bloc après seed.sql, puis l'annule.
-- Au moins 6 @refuse, et des @accepte pour les cas limites valides.
-- =====================================================================

-- @refuse nom de cinéma en double
INSERT INTO CINEMA (id, nom, adresse) VALUES (99, 'Cinéma Darcy', '99 Rue Test, 21000 Dijon');

-- @refuse adresse de cinéma en double
INSERT INTO CINEMA (id, nom, adresse) VALUES (99, 'Cinéma Test', '8 Place Darcy, 21000 Dijon');

-- @refuse capacité de salle nulle
INSERT INTO SALLE (id, id_cinema, nom, capacite) VALUES (99, 1, 'Salle Test', 0);

-- @refuse deux salles de même nom dans un même cinéma
INSERT INTO SALLE (id, id_cinema, nom, capacite) VALUES (99, 1, 'Salle 1', 50);

-- @refuse titre de film en double
INSERT INTO FILM (id, titre, id_genre, duree, annee_sortie) VALUES (99, 'Inception', 4, 120, 2020);

-- @refuse durée de film nulle
INSERT INTO FILM (id, titre, id_genre, duree, annee_sortie) VALUES (99, 'Film Test', 1, 0, 2020);

-- @refuse places vendues négatives
INSERT INTO SEANCE (id, id_salle, id_film, debut, prix, places_vendues) VALUES (99, 1, 1, '2027-01-11 10:00:00', 9.50, -1);

-- @refuse salle inexistante
INSERT INTO SEANCE (id, id_salle, id_film, debut, prix, places_vendues) VALUES (99, 999, 1, '2027-01-11 10:00:00', 9.50, 10);

-- @accepte prix inconnu (NULL)
INSERT INTO SEANCE (id, id_salle, id_film, debut, prix, places_vendues) VALUES (99, 1, 1, '2027-01-11 10:00:00', NULL, 10);

-- @accepte places vendues à zéro
INSERT INTO SEANCE (id, id_salle, id_film, debut, prix, places_vendues) VALUES (99, 1, 1, '2027-01-11 10:00:00', 9.50, 0);

-- @accepte cinéma sans salle
INSERT INTO CINEMA (id, nom, adresse) VALUES (99, 'Cinéma Vide', '1 Rue Vide, 21000 Dijon');

-- @accepte film avec année de sortie NULL
INSERT INTO FILM (id, titre, id_genre, duree, annee_sortie) VALUES (99, 'Film Sans Année', 1, 100, NULL);