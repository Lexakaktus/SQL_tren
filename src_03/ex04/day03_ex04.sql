(SELECT  pi.name AS pizzeria_name  FROM person_order po
INNER JOIN person p ON po.person_id = p.id
INNER JOIN menu m ON po.menu_id = m.id
INNER JOIN pizzeria pi ON  m.pizzeria_id = pi.id
WHERE gender= 'female'
EXCEPT
-- person_id, p.name, p.gender, menu_id, po.id As id_order, m.pizza_name,
SELECT  pi.name AS pizzeria_name  FROM person_order po
INNER JOIN person p ON po.person_id = p.id
INNER JOIN menu m ON po.menu_id = m.id
INNER JOIN pizzeria pi ON  m.pizzeria_id = pi.id
WHERE gender= 'male')
UNION
(SELECT  pi.name AS pizzeria_name  FROM person_order po
INNER JOIN person p ON po.person_id = p.id
INNER JOIN menu m ON po.menu_id = m.id
INNER JOIN pizzeria pi ON  m.pizzeria_id = pi.id
WHERE gender= 'male'
EXCEPT
-- person_id, p.name, p.gender, menu_id, po.id As id_order, m.pizza_name,
SELECT  pi.name AS pizzeria_name  FROM person_order po
INNER JOIN person p ON po.person_id = p.id
INNER JOIN menu m ON po.menu_id = m.id
INNER JOIN pizzeria pi ON  m.pizzeria_id = pi.id
WHERE gender= 'female')

ORDER BY pizzeria_name