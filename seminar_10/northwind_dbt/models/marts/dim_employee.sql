SELECT
    employee_id AS iddim_employee,
    first_name,
    last_name,
    birth_date
FROM {{ ref('stg_employees') }}

UNION ALL

SELECT -1, 'Unknown', 'Unknown', NULL