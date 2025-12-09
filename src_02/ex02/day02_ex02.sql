SELECT  COALESCE(p.name, '-') AS person_name, 
 pv.visit_date,
  COALESCE(piz.name, '-') AS pizzeria_name 

FROM person_visits pv 
    right JOIN  person p ON p.id = pv.person_id AND pv.visit_date BETWEEN '2022-01-01' AND '2022-01-03'
    FULL JOIN pizzeria piz ON piz.id = pv.pizzeria_id AND pv.visit_date BETWEEN '2022-01-01' AND '2022-01-03'
ORDER BY 1,2,3

