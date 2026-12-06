SELECT
    TRIM(customer_id)::INT AS customer_id,
    REPLACE(TRIM(customer_name), '''''', '''') AS customer_name,
    NULLIF(REPLACE(TRIM(contact_name), '''''', ''''), '') AS contact_name,
    NULLIF(REPLACE(TRIM(address), '''''', ''''), '') AS address,
    NULLIF(TRIM(city), '') AS city,
    NULLIF(TRIM(postal_code), '') AS postal_code,
    NULLIF(TRIM(country), '') AS country
FROM {{ source('bronze', 'customers') }}