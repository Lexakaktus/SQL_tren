CREATE VIEW v_price_with_discount AS 
(SELECT name, pizza_name, price,
 round(m.price*0.9)AS discount_price FROM person_order
INNER JOIN person p ON person_id = p.id
INNER JOIN menu m ON menu_id = m.id
ORDER BY p.name, pizza_name)