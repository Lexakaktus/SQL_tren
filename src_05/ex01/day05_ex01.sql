SET enable_seqscan = off;
EXPLAIN ANALYZE
SELECT pizza_name, pizzeria.name
pizzeria_name FROM menu m
INNER JOIN pizzeria ON m.pizzeria_id=pizzeria.id