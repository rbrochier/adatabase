/* QUESTION 1 */
SELECT
    COUNT(*) AS "Total d'objets déposés",
    SUM(o.poids) AS "Poids total déposé"
FROM
    depose d
    JOIN objet o ON o.depose_id = d.id
WHERE
    d.date_depose BETWEEN '2026-11-01' AND '2026-11-30';

/* QUESTION 2 */
/* J'ai découvert la notion de CURRENT_DATE , très pratique. 
Le WHERE permet de restreindre la requête avec la condition de 
la date de mise en rayon
est inférieure ou égale à la date du jour et 
si la date de sortie est IS NULL ou bien postérieure à la date actuelle
 */
SELECT
    objet_id,
    CURRENT_DATE - date_rayon AS "jours de présences"
FROM
    boutique
WHERE
    date_rayon <= CURRENT_DATE
    AND (
        date_sortie IS NULL
        OR date_sortie > CURRENT_DATE
    )
ORDER BY
    "jours de présences";

/* QUESTION 3 */
/* J'ai pu apprendre la notion de COALESCE qui permet de faire des calculs sans erreurs.
dans ce cas présent, s'il rencontre une valeur NULL il la remplace par 0 
et cela ne fait pas d'erreur sur les calculs entre prix de ventes et montants de remises.
 */
SELECT
    o.categorie,
    SUM(prix_vente) AS "total en € ",
    COUNT(*) AS "nb d'objets vendus"
FROM
    vente v
    JOIN objet o ON o.id_objet = v.objet_id
GROUP BY
    o.categorie
ORDER BY
    "nb d'objets vendus" DESC;

SELECT
    o.categorie,
    SUM(v.prix_vente * v.qte_vente) - COALESCE(SUM(v.montant_remise), 0) AS "total en €",
    COUNT(*) AS "nb d'objets vendus"
FROM
    vente v
    JOIN objet o ON o.id_objet = v.objet_id
GROUP BY
    o.categorie
ORDER BY
    "total en €" DESC;

/* QUESTION 4 */
SELECT
    ROUND(SUM(temps_reparation) / 60.0, 2) AS "Heures de Benevolat"
FROM
    reparation r
    JOIN atelier a ON a.id_session = r.session_id
WHERE
    a.date_atelier BETWEEN '2026-01-01' AND '2026-12-31';

/* QUESTION 5 */
SELECT
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE
                statut = 'Réussie'
        ) / COUNT(*),
        1
    ) AS "Taux de Réussite en %",
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE
                statut = 'Echouée'
        ) / COUNT(*),
        1
    ) AS "Taux d'Echec en %"
FROM
    reparation;

/* QUESTION 6 */
SELECT
    *
FROM
    adherent
WHERE
    nb_depots > 3;

/* QUESTION 7 */
SELECT
    SUM(o.poids)
FROM
    objet o
    JOIN recyclage r ON r.objet_id = o.id_objet
WHERE
    r.type != 'Dechetterie';

/* QUESTION 8 */
SELECT
    ROUND(100.0 * SUM(nb_presences) / SUM(nb_inscrits), 1) AS "Taux de présence en %"
FROM
    atelier;


/* QUESTION 9 */

SELECT *
FROM benevole
WHERE competences = 'électricité';


/* QUESTION 10 */

SELECT *
FROM boutique 
WHERE date_rayon <= CURRENT_DATE - INTERVAL '6 months'
AND date_sortie IS NULL;
