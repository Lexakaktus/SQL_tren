SELECT  pizza_name, price, p.name AS pizzeria_name, pv.visit_date, per.name  FROM menu m
INNER JOIN pizzeria p ON m.pizzeria_id = p.id
INNER JOIN person_visits pv ON pv.pizzeria_id = p.id
INNER JOIN person per ON pv.person_id = per.id
INNER JOIN person_order po ON (po.order_date=pv.visit_date )
WHERE per.name = 'Kate' AND (price BETWEEN 800 AND 1000) 
-- AND po.person_id=pv.person_id
ORDER BY pizza_name, price, pizzeria_name