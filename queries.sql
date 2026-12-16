/* QUESTION 1 */
/* Combien d'objets avons-nous reçus le mois dernier, et quel poids total ? */
/*  Total d'objets déposés | Poids total déposé 
 ------------------------+--------------------
 19 |               64.8 */
SELECT
    COUNT(*) AS "Total d'objets déposés",
    SUM(o.poids) AS "Poids total déposé"
FROM
    depose d
    JOIN objet o ON o.depose_id = d.id
WHERE
    d.date_depose BETWEEN '2026-11-01'
    AND '2026-11-30';

/* QUESTION 2 */
/* Quels objets sont actuellement en rayon, et depuis combien de temps ?
 */
/* J'ai découvert la notion de CURRENT_DATE , très pratique. 
 Le WHERE permet de restreindre la requête avec la condition de 
 la date de mise en rayon
 est inférieure ou égale à la date du jour et 
 si la date de sortie est IS NULL ou bien postérieure à la date actuelle
 
 
 objet_id | jours de présences 
 ----------+--------------------
 18 |                175
 20 |                200
 10 |                301
 8 |                340
 (4 rows)
 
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
/* Quelle catégorie se vend le mieux ? Laquelle rapporte le plus ?
 */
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

/* 
 Les livres se vendent le mieux. */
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

/*     Le mobilier rapport le plus.
 categorie    | total en € | nb d'objets vendus 
 ----------------+------------+--------------------
 mobilier       |      72.00 |                  2 */
/* QUESTION 4 */
/* Combien d'heures de bénévolat ont été consacrées à la réparation cette année ?
 
 
 */
SELECT
    ROUND(SUM(temps_reparation) / 60.0, 2) AS "Heures de Benevolat"
FROM
    reparation r
    JOIN atelier a ON a.id_session = r.session_id
WHERE
    a.date_atelier BETWEEN '2026-01-01'
    AND '2026-12-31';

/* QUESTION 5 */
/* Quel est le taux de réussite des réparations, par bénévole et globalement ? */


/* Taux Global  */
/*  Taux de Réussite en % | Taux d'Echec en % 
 -----------------------+-------------------
 72.7 |              27.3 */
/* Taux par Benevole */
/*  Taux de Réussite en % | Taux d'Echec en % | reparateur | nom_benevole 
-----------------------+-------------------+------------+--------------
                  66.7 |              33.3 |          1 | Martin
                 100.0 |               0.0 |          4 | Lefèvre
                 100.0 |               0.0 |          5 | Okafor
                  50.0 |              50.0 |          3 | Gonzalez
(4 rows)  */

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
    ) AS "Taux d'Echec en %",
    reparateur,
   b.nom_benevole
FROM
    reparation r
JOIN benevole b ON b.id_benevole = r.reparateur     
    GROUP BY reparateur, b.nom_benevole;

/* QUESTION 6 */
/* Quelles personnes nous ont fait plus de trois dépôts ?*/

/*  Brochier     | Richard   
    Ewins        | Sophie
    Marcou       | Julien
    Benali       | Karim
    Nguyen       | Thao
    Diallo       | Aminata */   

 
SELECT
    *
FROM
    adherent
WHERE
    nb_depots > 3;

/* QUESTION 7 */
/* Quel poids total avons-nous détourné de la déchetterie (tout ce qui n'est pas recyclé) ?
 */
 
 SELECT
    SUM(o.poids)
FROM
    objet o
    JOIN recyclage r ON r.objet_id = o.id_objet
WHERE
    r.type != 'Dechetterie';

/* QUESTION 8 */
/* Quel est le taux de présence réelle sur nos ateliers ?
 */

SELECT
    ROUND(100.0 * SUM(nb_presences) / SUM(nb_inscrits), 1) AS "Taux de présence en %"
FROM
    atelier;

/* QUESTION 9 */
/* Quels bénévoles ont la compétence « électricité » ?
 */

SELECT
    *
FROM
    benevole
WHERE
    competences = 'électricité';

/* QUESTION 10 */
/* Quels objets sont en rayon depuis plus de six mois et devraient être sortis ?
 */

/* j'ai appris l'utilisation de INTERVAL que je ne connaissais pas.
j'ai également rajouté des objets dans mon seeds pour avoir un semblant de réponse à ma requête.*/
 
 SELECT *
 FROM boutique 
 WHERE date_rayon <= CURRENT_DATE - INTERVAL '6 months'
 AND date_sortie IS NULL;