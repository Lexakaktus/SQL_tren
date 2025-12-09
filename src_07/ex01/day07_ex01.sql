SELECT  p.name , count(*) AS count_of_visits 
FROM person_visits INNER JOIN person p ON p.id=person_id
GROUP BY p.name
ORDER BY 2 desc , 1 ASC LIMIT 4;

-- day 04,ex07 