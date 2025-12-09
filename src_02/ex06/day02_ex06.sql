-- 

SELECT pizza_name, p.name AS pizzeria_name FROM menu m
INNER JOIN pizzeria p ON m.pizzeria_id = p.id
INNER JOIN person_order po ON m.id = po.menu_id
INNER JOIN person per ON po.person_id = per.id
WHERE per.name = 'Denis' OR per.name = 'Anna'
ORDER BY pizza_name, pizzeria_name