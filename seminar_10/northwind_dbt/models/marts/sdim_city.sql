SELECT
    ROW_NUMBER() OVER (ORDER BY city)::INT AS idsdim_city,
    city AS city_name
FROM (SELECT DISTINCT city FROM {{ ref('stg_customers') }} WHERE city IS NOT NULL) c

UNION ALL

SELECT -1, 'Unknown'