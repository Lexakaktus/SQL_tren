SELECT id, name,
    CASE
    WHEN (
    SELECT age 
     ) BETWEEN 10 AND 20 THEN 'interval #1'
    WHEN ((
    SELECT age 
     ) > 20 AND (
    SELECT age 
     )<24) THEN 'interval #2'
    ELSE 'interval #3'
    END AS interval_info
FROM person
ORDER BY interval_info