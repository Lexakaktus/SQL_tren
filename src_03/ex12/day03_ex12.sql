
insert into person_order  (id,person_id, menu_id, order_date)
SELECT g+ (SELECT max(id) FROM person_order) as id , 
id as person_id,
(SELECT id FROM menu WHERE pizza_name = 'greek pizza') as menu_id,
'2022-02-25' as order_date 
FROM person 
INNER JOIN GENERATE_SERIES(1,(SELECT count(*)FROM person)) as g on g=person.id;
