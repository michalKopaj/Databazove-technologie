{{ config(
    indexes=[
        {'columns': ['dim_date_iddim_date']},
        {'columns': ['dim_customer_iddim_customer']},
        {'columns': ['dim_shipper_iddim_shipper']},
        {'columns': ['dim_product_iddim_product']},
        {'columns': ['dim_time_iddim_time']},
        {'columns': ['dim_employee_iddim_employee']}
    ]
) }}

SELECT
    od.order_detail_id AS idfact_orders,
    od.order_id,
    od.quantity,
    COALESCE(p.price, 0) AS product_price,
    od.quantity * COALESCE(p.price, 0) AS sales_amount,
    COALESCE(TO_CHAR(o.order_date, 'YYYYMMDD')::INT, -1) AS dim_date_iddim_date,
    COALESCE(c.iddim_customer, -1) AS dim_customer_iddim_customer,
    COALESCE(s.iddim_shipper, -1) AS dim_shipper_iddim_shipper,
    COALESCE(p.iddim_product, -1) AS dim_product_iddim_product,
    COALESCE(TO_CHAR(o.order_ts, 'HH24MISS')::INT, 0) AS dim_time_iddim_time,
    COALESCE(e.iddim_employee, -1) AS dim_employee_iddim_employee
FROM {{ ref('stg_order_details') }} od
LEFT JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
LEFT JOIN {{ ref('dim_product') }} p ON p.iddim_product = od.product_id
LEFT JOIN {{ ref('dim_customer') }} c ON c.iddim_customer = o.customer_id
LEFT JOIN {{ ref('dim_shipper') }} s ON s.iddim_shipper = o.shipper_id
LEFT JOIN {{ ref('dim_employee') }} e ON e.iddim_employee = o.employee_id