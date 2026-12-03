SELECT
    customer_key,
    customer_id,
    customer_name,
    {{ clean_text('city') }} AS city,
    customer_segment,
    signup_date

FROM `project-10edabfe-3609-44f2-ae7.ecommerce_warehouse.dim_customers`