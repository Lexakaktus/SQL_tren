SELECT address, pi.name, count(*) AS count_of_orders
FROM person_order AS po
INNER JOIN menu ON menu.id= po.menu_id
INNER JOIN pizzeria pi ON menu.pizzeria_id= pi.id 
INNER JOIN person p ON po.person_id= p.id
GROUP BY address, pi.name
ORDER BY 1,2