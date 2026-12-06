SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT AS iddim_date,
    d::DATE AS full_date,
    EXTRACT(day FROM d)::INT AS day,
    EXTRACT(isodow FROM d)::INT AS weekday,
    EXTRACT(year FROM d)::INT AS year,
    EXTRACT(week FROM d)::INT AS week,
    EXTRACT(quarter FROM d)::INT AS sdim_quarter_idsdim_quarter,
    EXTRACT(month FROM d)::INT AS sdim_month_idsdim_month
FROM GENERATE_SERIES(
    (SELECT MIN(order_date) FROM {{ ref('stg_orders') }}),
    (SELECT MAX(order_date) FROM {{ ref('stg_orders') }}),
    INTERVAL '1 day'
) AS gs(d)

UNION ALL

SELECT -1, NULL, 0, 0, 0, 0, -1, -1