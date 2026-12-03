SELECT
    order_id,
    customer_key,
    product_key,
    order_date,
    quantity,
    unit_price,
    quantity * unit_price AS total_amount
FROM `project-10edabfe-3609-44f2-ae7.ecommerce_warehouse.fact_orders`