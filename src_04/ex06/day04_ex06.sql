CREATE Materialized VIEW mv_dmitriy_visits_and_eats AS
(SELECT  p.name AS pizzeria_name FROM menu m
INNER JOIN pizzeria p ON m.pizzeria_id = p.id
INNER JOIN person_visits pv ON pv.pizzeria_id = p.id
INNER JOIN person per ON pv.person_id = per.id
WHERE per.name = 'Dmitriy' AND price <800 AND visit_date = '2022-01-08'
);
-- SELECT * FROM mv_dmitriy_visits_and_eats