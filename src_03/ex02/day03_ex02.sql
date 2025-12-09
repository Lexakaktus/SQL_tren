SELECT  pizza_name , price, p.name AS pizzeria_name
FROM (SELECT id  AS menu_id FROM menu me
EXCEPT
SELECT menu_id FROM person_order) AS me
INNER JOIN menu m ON me.menu_id=m.id
INNER JOIN pizzeria p ON m.pizzeria_id = p.id

ORDER BY  pizza_name,  price