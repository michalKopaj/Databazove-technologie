SELECT
    MAKE_DATE(d.year, m.month, 1) AS sales_month,
    m.month_name,
    d.year,
    COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.quantity) AS units_sold,
    ROUND(SUM(f.sales_amount), 2) AS revenue
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_date') }} d ON d.iddim_date = f.dim_date_iddim_date
JOIN {{ ref('sdim_month') }} m ON m.idsdim_month = d.sdim_month_idsdim_month
WHERE f.dim_date_iddim_date <> -1
GROUP BY d.year, m.month, m.month_name