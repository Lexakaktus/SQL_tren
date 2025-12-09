(SELECT  pizzeria.name, count(*) AS count, 'visit' AS action_type
FROM person_visits INNER JOIN pizzeria ON pizzeria_id= pizzeria.id
GROUP BY name
ORDER BY  2 DESC
LIMIT 3)
UNION (
SELECT  pizzeria.name, count(*) AS count, 'order' AS action_type
FROM person_order INNER JOIN menu ON menu_id=menu.id
INNER JOIN pizzeria ON pizzeria_id = pizzeria.id
GROUP BY name
ORDER BY  2 DESC
LIMIT 3)
ORDER BY 3 ASC, 2 DESC;