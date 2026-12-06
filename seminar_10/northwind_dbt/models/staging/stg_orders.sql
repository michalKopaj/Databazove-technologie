SELECT
    TRIM(order_id)::INT AS order_id,
    NULLIF(TRIM(customer_id), '')::INT AS customer_id,
    NULLIF(TRIM(employee_id), '')::INT AS employee_id,
    NULLIF(TRIM(order_date), '')::TIMESTAMP AS order_ts,
    NULLIF(TRIM(order_date), '')::DATE AS order_date,
    NULLIF(TRIM(shipper_id), '')::INT AS shipper_id
FROM {{ source('bronze', 'orders') }}