SELECT fi.name AS person_name1 , se.name AS 
person_name2 , fi.address AS 
common_address FROM person fi
INNER JOIN person se ON (fi.address=se.address AND fi.id>se.id)
ORDER BY 1,2,3 