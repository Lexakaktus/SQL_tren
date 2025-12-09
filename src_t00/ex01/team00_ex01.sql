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
  AND (cost = (SELECT MAX(cost) FROM temp_paths WHERE LENGTH(path) = (SELECT MAX(LENGTH(path)) FROM temp_paths)) OR cost = (SELECT MIN(cost) FROM temp_paths WHERE LENGTH(path) = (SELECT MAX(LENGTH(path)) FROM temp_paths)))
ORDER BY  total_cost, tour;
