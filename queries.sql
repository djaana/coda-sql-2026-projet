-- =====================================================================
-- Cinémas de Dijon - requêtes
-- Une seule requête SELECT après chaque marqueur « -- Qn ». Ne changez
-- ni les marqueurs ni les noms de colonnes demandés.
-- Semaine de référence : du lundi 11 au dimanche 17 janvier 2027.
-- =====================================================================

-- Q1 Séances de la semaine et prix moyen, pour chaque cinéma (cinema, nb_seances, prix_moyen)
SELECT ci.cinema, count(s.debut) AS nb_seances, round(avg(s.prix), 2) AS prix_moyen
FROM v_cinema ci
LEFT JOIN v_seance s ON s.cinema = ci.cinema
  AND s.debut >= '2027-01-11' AND s.debut < '2027-01-18'
GROUP BY ci.cinema;

-- Q2 Séance la moins remplie, ex æquo compris (cinema, salle, film, debut, taux_remplissage)
SELECT cinema, salle, film, debut, round(places_vendues::numeric / capacite, 2) AS taux_remplissage
FROM v_seance
WHERE debut >= '2027-01-11' AND debut < '2027-01-18'
ORDER BY round(places_vendues::numeric / capacite, 2)
FETCH FIRST 1 ROW WITH TIES;

-- Q3 Films projetés dans au moins 3 cinémas (film, nb_cinemas)
SELECT film, count(DISTINCT cinema) AS nb_cinemas
FROM v_seance
WHERE debut >= '2027-01-11' AND debut < '2027-01-18'
GROUP BY film
HAVING count(DISTINCT cinema) >= 3
ORDER BY nb_cinemas DESC, film;

-- Q4 Films sans aucune séance de la semaine à moins de 7 € (film)
SELECT film FROM v_film
EXCEPT
SELECT film FROM v_seance
WHERE debut >= '2027-01-11' AND debut < '2027-01-18'
  AND prix < 7;

-- Q5 Top 3 des films par places vendues, ex æquo compris (film, places_vendues)
SELECT film, sum(places_vendues) AS places_vendues
FROM v_seance
WHERE debut >= '2027-01-11' AND debut < '2027-01-18'
GROUP BY film
ORDER BY sum(places_vendues) DESC
FETCH FIRST 3 ROWS WITH TIES;