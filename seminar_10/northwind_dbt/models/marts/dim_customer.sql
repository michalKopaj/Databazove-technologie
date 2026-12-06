SELECT
    c.customer_id AS iddim_customer,
    c.customer_name,
    c.contact_name,
    c.address,
    COALESCE(co.idsdim_country, -1) AS sdim_country_idsdim_country,
    COALESCE(ci.idsdim_city, -1) AS sdim_city_idsdim_city
FROM {{ ref('stg_customers') }} c
LEFT JOIN {{ ref('sdim_country') }} co ON co.country_name = c.country
LEFT JOIN {{ ref('sdim_city') }} ci ON ci.city_name = c.city

UNION ALL

SELECT -1, 'Unknown', NULL, NULL, -1, -1