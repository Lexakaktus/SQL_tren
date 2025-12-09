SELECT 
    order_date,
    CONCAT(p.name, ' (age:', p.age, ')') AS person_information
FROM 
    (SELECT person_id as id, order_date 
        from person_order po  ) AS pers_order 
NATURAl JOIN  person p 
ORDER BY 
    order_date, person_information ASC;