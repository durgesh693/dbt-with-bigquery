{% snapshot customer_snapshot %}

{{
    config(
        target_schema='dbt_snapshots',
        unique_key='customer_key',
        strategy='check',
        check_cols=['city', 'customer_segment']
    )
}}

SELECT
    customer_key,
    city,
    customer_segment
FROM `project-10edabfe-3609-44f2-ae7.ecommerce_warehouse.dim_customers`

{% endsnapshot %}