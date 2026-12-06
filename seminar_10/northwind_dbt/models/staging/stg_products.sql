SELECT
    TRIM(product_id)::INT AS product_id,
    REPLACE(TRIM(product_name), '''''', '''') AS product_name,
    NULLIF(TRIM(supplier_id), '')::INT AS supplier_id,
    NULLIF(TRIM(category_id), '')::INT AS category_id,
    NULLIF(TRIM(unit), '') AS unit,
    NULLIF(TRIM(price), '')::NUMERIC(10,2) AS price
FROM {{ source('bronze', 'products') }}