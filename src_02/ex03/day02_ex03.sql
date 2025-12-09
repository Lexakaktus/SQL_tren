WITH all_dates AS (
    SELECT '2022-01-01'::date + s.a AS missing_date 
    FROM generate_series(0, 9, 1) AS s(a)
)
SELECT ad.missing_date
FROM all_dates ad
LEFT JOIN (
    SELECT DISTINCT visit_date  
    FROM person_visits
    WHERE person_id = 1 OR person_id = 2
) pv ON ad.missing_date = pv.visit_date
WHERE pv.visit_date IS NULL
ORDER BY ad.missing_date;