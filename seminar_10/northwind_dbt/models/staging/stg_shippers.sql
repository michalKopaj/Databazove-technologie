SELECT
    TRIM(shipper_id)::INT AS shipper_id,
    TRIM(shipper_name) AS shipper_name,
    NULLIF(TRIM(phone), '') AS phone
FROM {{ source('bronze', 'shippers') }}