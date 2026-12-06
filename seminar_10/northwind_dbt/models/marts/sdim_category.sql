SELECT
    category_id AS idsdim_category,
    category_name
FROM {{ ref('stg_categories') }}

UNION ALL

SELECT -1, 'Unknown'