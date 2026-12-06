SELECT
    c.category_name,
    COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.quantity) AS units_sold,
    ROUND(SUM(f.sales_amount), 2) AS revenue,
    ROUND(100.0 * SUM(f.sales_amount) / SUM(SUM(f.sales_amount)) OVER (), 1) AS revenue_share_pct
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_product') }} p ON p.iddim_product = f.dim_product_iddim_product
JOIN {{ ref('sdim_category') }} c ON c.idsdim_category = p.sdim_category_idsdim_category
GROUP BY c.category_name