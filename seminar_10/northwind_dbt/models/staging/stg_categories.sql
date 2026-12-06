SELECT
    TRIM(category_id)::INT AS category_id,
    TRIM(category_name) AS category_name,
    NULLIF(TRIM(description), '') AS description
FROM {{ source('bronze', 'categories') }}