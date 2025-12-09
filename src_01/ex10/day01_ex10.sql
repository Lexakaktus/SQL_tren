
SELECT p.name AS person_name, m.pizza_name ,  piz.name AS pizzeria_name
FROM person  p 

INNER JOIN person_order po ON po.person_id = p.id 
INNER JOIN menu m ON m.id= po.menu_id 
INNER JOIN pizzeria piz ON piz.id = m.pizzeria_id 
ORDER BY 1,2,3;

-- , menu_id