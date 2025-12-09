
CREATE VIEW  v_generated_dates AS
    SELECT '2022-01-01'::date + s.a AS missing_date 
    FROM generate_series(0, 30, 1) AS s(a);