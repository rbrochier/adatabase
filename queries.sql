/* QUESTION 1 */

SELECT COUNT  (*) AS "Total d'objets déposés",
       SUM(o.poids) AS "Poids total déposé"
FROM depose d
JOIN objet o ON o.depose_id = d.id
WHERE d.date_depose BETWEEN '2026-11-01' AND '2026-11-30';


/* QUESTION 2 */

SELECT objet_id,
CURRENT_DATE - date_rayon AS "jours de présences"
FROM boutique 
WHERE date_rayon <= CURRENT_DATE
AND (date_sortie IS NULL OR date_sortie > CURRENT_DATE)
ORDER BY "jours de présences";

/* QUESTION 3 */

SELECT o.categorie, SUM(prix_vente) AS "total en € ", 
COUNT (*) AS "nb d'objets vendus"
FROM vente v
JOIN objet o ON o.id_objet = v.objet_id 
GROUP BY o.categorie
ORDER BY "nb d'objets vendus" DESC;


SELECT o.categorie, SUM(prix_vente) AS "total en € ", 
COUNT (*) AS "nb d'objets vendus"
FROM vente v
JOIN objet o ON o.id_objet = v.objet_id 
GROUP BY o.categorie
ORDER BY "total en € " DESC;