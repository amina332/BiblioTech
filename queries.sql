
USE bib;

-- Besoin client : consulter les 10 premiers ouvrages par ordre alphabétique.
SELECT *
FROM ouvrages
ORDER BY titre ASC
LIMIT 10;

-- Besoin client : consulter les 10 premiers adhérents par ordre alphabétique.
SELECT *FROM adherents ORDER BY nom ASC LIMIT 10;

-- Besoin client : consulter les 10 prêts les plus récents.
SELECT *FROM prets ORDER BY date_sortie DESC LIMIT 10;

SELECT
    p.id_prets,
    a.nom,
    a.prenom,
    o.titre
FROM prets p
JOIN adherents a 
ON p.id_adherents = a.id_adherents

JOIN ouvrages o 
ON p.id_ouvrages = o.id_ouvrages;

SELECT *
FROM prets
WHERE date_retour_reelle IS NULL
AND date_retour_prevue < CURRENT_DATE
ORDER BY date_retour_prevue ASC
LIMIT 10;

SELECT *
FROM prets
WHERE date_retour_reelle IS NOT NULL
ORDER BY date_retour_reelle DESC
LIMIT 10;

SELECT o.* FROM ouvrages o LEFT JOIN prets p ON o.id_ouvrages = p.id_ouvrages WHERE p.id_prets IS NULL;     /*afficher les ouvrages jamais emprunte*/

SELECT a.nom, a.prenom, COUNT(p.id_prets) AS nombre_prets
 FROM adherents a
 LEFT JOIN prets p
 ON a.id_adherents = p.id_adherents GROUP BY a.id_adherents, a.nom, a.prenom;     /*cmpter le nombre de prets pour chaque adherent*/

SELECT      /*afficher les adherents qui ont effectue au moins 2 pret*/
    a.nom,
    a.prenom,
    COUNT(p.id_prets) AS nombre_prets
FROM adherents a
INNER JOIN prets p
ON a.id_adherents = p.id_adherents
GROUP BY a.id_adherents, a.nom, a.prenom
HAVING COUNT(p.id_prets) >= 2;
