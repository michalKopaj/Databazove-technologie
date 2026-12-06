SELECT
    supplier_id AS idsdim_supplier,
    supplier_name,
    contact_name,
    city,
    country
FROM {{ ref('stg_suppliers') }}

UNION ALL

SELECT -1, 'Unknown', NULL, NULL, NULL