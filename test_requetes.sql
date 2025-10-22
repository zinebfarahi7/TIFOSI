USE tifosi;

-- Q1. Noms des focaccias (A->Z)
SELECT nom FROM focaccia ORDER BY nom;

-- Q2. Nombre total d’ingrédients
SELECT COUNT(*) AS nb_ingredients FROM ingredient;

-- Q3. Prix moyen des focaccias
SELECT ROUND(AVG(prix), 2) AS prix_moyen FROM focaccia;

-- Q4. Boissons avec leur marque (tri boisson)
SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b
LEFT JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom;

-- Q5. Ingrédients pour une "Raclaccia"
SELECT i.nom
FROM focaccia f
JOIN comprend c ON c.id_focaccia = f.id_focaccia
JOIN ingredient i ON i.id_ingredient = c.id_ingredient
WHERE f.nom = 'Raclaccia'
ORDER BY i.nom;

-- Q6. Nom + nombre d’ingrédients par focaccia
SELECT f.nom, COUNT(c.id_ingredient) AS nb_ingredients
FROM focaccia f
LEFT JOIN comprend c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY f.nom;

-- Q7. Focaccia qui a le plus d’ingrédients
SELECT f.nom, COUNT(c.id_ingredient) AS nb_ingredients
FROM focaccia f
LEFT JOIN comprend c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
HAVING COUNT(c.id_ingredient) = (
  SELECT MAX(nb) FROM (
    SELECT COUNT(*) AS nb
    FROM comprend
    GROUP BY id_focaccia
  ) t
)
ORDER BY f.nom;

-- Q8. Focaccias qui contiennent de l'ail
SELECT DISTINCT f.nom
FROM focaccia f
JOIN comprend c ON c.id_focaccia = f.id_focaccia
JOIN ingredient i ON i.id_ingredient = c.id_ingredient
WHERE i.nom = 'Ail'
ORDER BY f.nom;

-- Q9. Ingrédients inutilisés
SELECT i.nom
FROM ingredient i
LEFT JOIN comprend c ON c.id_ingredient = i.id_ingredient
WHERE c.id_focaccia IS NULL
ORDER BY i.nom;

-- Q10. Focaccias sans champignons
SELECT f.nom
FROM focaccia f
WHERE NOT EXISTS (
  SELECT 1
  FROM comprend c
  JOIN ingredient i ON i.id_ingredient = c.id_ingredient
  WHERE c.id_focaccia = f.id_focaccia
    AND i.nom = 'Champignon'
)
ORDER BY f.nom;
