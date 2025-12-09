SELECT  per.name FROM menu m
INNER JOIN pizzeria p ON m.pizzeria_id = p.id
INNER JOIN person_order po ON m.id = po.menu_id
INNER JOIN person per ON po.person_id = per.id
WHERE gender ='female' AND (pizza_name = 'cheese pizza' )

INTERSECT 
SELECT  per.name FROM menu m
INNER JOIN pizzeria p ON m.pizzeria_id = p.id
INNER JOIN person_order po ON m.id = po.menu_id
INNER JOIN person per ON po.person_id = per.id
WHERE gender ='female' AND (pizza_name = 'pepperoni pizza' )
ORDER BY name  