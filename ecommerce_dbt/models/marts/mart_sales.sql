SELECT
    o.order_id,
    o.customer_key,
    o.product_key,
    o.order_date,
    o.quantity,
    p.product_name,
    p.category,
    p.unit_price,
    o.quantity * p.unit_price AS revenue
FROM {{ ref('stg_fact_orders') }} AS o
LEFT JOIN {{ ref('stg_dim_products') }} AS p
    ON o.product_key = p.product_key