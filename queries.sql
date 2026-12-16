SELECT COUNT  (*) AS "Total d'objets déposés",
       SUM(o.poids) AS "Poids total déposé"
FROM depose d
JOIN objet o ON o.depose_id = d.id
WHERE d.date_depose BETWEEN '2026-11-01' AND '2026-11-30';



