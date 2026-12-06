SELECT
    p.product_id AS iddim_product,
    p.product_name,
    p.unit AS product_unit,
    p.price,
    COALESCE(s.idsdim_supplier, -1) AS sdim_supplier_idsdim_supplier,
    COALESCE(c.idsdim_category, -1) AS sdim_category_idsdim_category
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('sdim_supplier') }} s ON s.idsdim_supplier = p.supplier_id
LEFT JOIN {{ ref('sdim_category') }} c ON c.idsdim_category = p.category_id

UNION ALL

SELECT -1, 'Unknown', NULL, NULL, -1, -1