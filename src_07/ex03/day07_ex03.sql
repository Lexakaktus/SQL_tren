SELECT t1.name , t1.count+t2.count AS total_count
FROM (SELECT  pizzeria.name, count(*) AS count, 'visit' AS action_type
FROM person_visits INNER JOIN pizzeria ON pizzeria_id= pizzeria.id
GROUP BY name) AS t1 FULL JOIN (
    SELECT  pizzeria.name, count(*) AS count, 'order' AS action_type
FROM person_order INNER JOIN menu ON menu_id=menu.id
INNER JOIN pizzeria ON pizzeria_id = pizzeria.id
GROUP BY name
) AS t2 ON t1.name=t2.name
ORDER BY  2 DESC, 1 ASC

-- d4,ex7