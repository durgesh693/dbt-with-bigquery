SELECT
    customer_key,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS avg_order_value
FROM {{ ref('mart_sales') }}
GROUP BY customer_key