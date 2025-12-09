CREATE TABLE IF NOT EXISTS paths(
  point1 VARCHAR,
  point2 VARCHAR,
  cost INTEGER
);

INSERT INTO paths(point1, point2, cost)
VALUES
  ('a', 'b', 10),
  ('b', 'a', 10),
  ('a', 'c', 15),
  ('c', 'a', 15),
  ('a', 'd', 20),
  ('d', 'a', 20),
  ('b', 'd', 25),
  ('d', 'b', 25),
  ('d', 'c', 30),
  ('c', 'd', 30),
  ('b', 'c', 35),
  ('c', 'b', 35);

WITH RECURSIVE temp_paths AS (
  SELECT 
    point1 AS path,
    point1,
    point2,
    cost
  FROM paths
  WHERE point1 = 'a'
  
  UNION
  
  SELECT 
    CONCAT(temp_paths.path,',',paths.point1) AS path,
    paths.point1,
    paths.point2,
    temp_paths.cost+paths.cost
  FROM temp_paths
    JOIN paths ON temp_paths.point2 = paths.point1
  WHERE path NOT LIKE CONCAT('%', paths.point1, '%') AND (path NOT LIKE CONCAT('%', paths.point2, '%') or paths.point2='a')
)


SELECT
  cost AS total_cost,
  CONCAT('{', path, ',a}') AS tour
FROM temp_paths
WHERE LENGTH(path) = (SELECT MAX(LENGTH(path)) FROM temp_paths)
  AND cost = (SELECT MIN(cost) FROM temp_paths WHERE LENGTH(path) = (SELECT MAX(LENGTH(path)) FROM temp_paths))
ORDER BY tour;
