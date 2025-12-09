SELECT DISTINCT per.name FROM menu m
INNER JOIN pizzeria p ON m.pizzeria_id = p.id
INNER JOIN person_order po ON m.id = po.menu_id
INNER JOIN person per ON po.person_id = per.id
WHERE ( address = 'Moscow' OR address = 'Samara' ) 
AND gender ='male' AND (pizza_name = 'pepperoni pizza' OR pizza_name = 'mushroom pizza')

ORDER BY per.name DESC
