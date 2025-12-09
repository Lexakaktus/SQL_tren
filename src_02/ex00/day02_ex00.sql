SELECT piz.name, piz.rating 
FROM pizzeria AS piz
LEFT OUTER JOIN person_visits AS per ON
piz.id=per.pizzeria_id
WHERE per.pizzeria_id  IS  NULL
