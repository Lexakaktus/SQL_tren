SELECT person.name, count(*) AS count_of_visits
 FROM person_visits INNER JOIN person ON person_id=person.id
 GROUP BY name 
 HAVING count(*)>3;

--  d4, ex7