{{
    config(
        materialized='incremental',
        unique_key='order_id'
    )
}}

SELECT
    *
FROM {{ ref('stg_fact_orders') }}

{% if is_incremental() %}

WHERE order_date > (
    SELECT MAX(order_date)
    FROM {{ this }}
)

{% endif %}