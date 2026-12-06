SELECT
    TRIM(order_detail_id)::INT AS order_detail_id,
    NULLIF(TRIM(order_id), '')::INT AS order_id,
    NULLIF(TRIM(product_id), '')::INT AS product_id,
    TRIM(quantity)::INT AS quantity
FROM {{ source('bronze', 'order_details') }}