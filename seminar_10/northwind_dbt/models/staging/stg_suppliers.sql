SELECT
    TRIM(supplier_id)::INT AS supplier_id,
    REPLACE(TRIM(supplier_name), '''''', '''') AS supplier_name,
    NULLIF(REPLACE(TRIM(contact_name), '''''', ''''), '') AS contact_name,
    NULLIF(REPLACE(TRIM(address), '''''', ''''), '') AS address,
    NULLIF(TRIM(city), '') AS city,
    NULLIF(TRIM(postal_code), '') AS postal_code,
    NULLIF(TRIM(country), '') AS country,
    NULLIF(TRIM(phone), '') AS phone
FROM {{ source('bronze', 'suppliers') }}