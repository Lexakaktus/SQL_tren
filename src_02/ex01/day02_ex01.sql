SELECT dates.dates
FROM (
    SELECT '2022-01-01'::date + s.a AS dates 
    FROM generate_series(0, 9, 1) AS s(a)
) dates
LEFT JOIN (
    SELECT DISTINCT visit_date  
    FROM person_visits
    WHERE person_id = 1 OR person_id = 2
) pv ON dates.dates = pv.visit_date
WHERE pv.visit_date IS NULL
ORDER BY dates.dates;

