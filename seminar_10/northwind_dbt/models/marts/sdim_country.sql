SELECT
    ROW_NUMBER() OVER (ORDER BY country)::INT AS idsdim_country,
    country AS country_name
FROM (SELECT DISTINCT country FROM {{ ref('stg_customers') }} WHERE country IS NOT NULL) c

UNION ALL

SELECT -1, 'Unknown'