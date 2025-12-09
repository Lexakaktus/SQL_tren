SELECT mf.pizza_name, fir.name  AS pizzeria_name_1, sec.name  AS pizzeria_name_2, mf.price
--  sec.id  AS pizzeria_name_2, price 
 FROM (menu mf 
 INNER JOIN menu ms ON ( ms.pizzeria_id< mf.pizzeria_id 
 AND mf.price = ms.price AND ms.id<>mf.id 
 AND ms.pizza_name = mf.pizza_name ) )
 INNER JOIN pizzeria  fir ON mf.pizzeria_id = fir.id
 INNER JOIN pizzeria  sec ON ms.pizzeria_id = sec.id 
ORDER BY pizza_name