SELECT
    product_key,
    product_name,
    category,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS units_sold,
    SUM(revenue) AS total_revenue
FROM {{ ref('mart_sales') }}
GROUP BY
    product_key,
    product_name,
    category