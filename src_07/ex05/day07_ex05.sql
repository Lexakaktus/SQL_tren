SELECT DISTINCT person.name
 FROM person_order po 
 INNER JOIN person ON po.person_id=person.id
 ORDER BY 1