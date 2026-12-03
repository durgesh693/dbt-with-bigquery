SELECT
    product_key,
    product_id,
    product_name,
    TRIM(category) AS category,
    unit_price,
    product_tier
FROM `project-10edabfe-3609-44f2-ae7.ecommerce_warehouse.dim_products`