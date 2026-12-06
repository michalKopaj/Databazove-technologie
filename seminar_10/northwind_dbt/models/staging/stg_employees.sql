SELECT
    TRIM(employee_id)::INT AS employee_id,
    TRIM(first_name) AS first_name,
    TRIM(last_name) AS last_name,
    NULLIF(TRIM(birth_date), '')::DATE AS birth_date
FROM {{ source('bronze', 'employees') }}