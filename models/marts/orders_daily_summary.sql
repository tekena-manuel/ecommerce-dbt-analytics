-- orders_daily_summary
-- Grain: one row per order_date and country

with base as (

    select
        order_id,
        order_date,
        country,
        quantity,
        unit_price,
        status
    from {{ ref('fct_orders') }}

),

completed_orders as (

    select
        order_date,
        country,
        count(distinct order_id)       as orders_count,
        sum(quantity)                  as total_quantity,
        sum(quantity * unit_price)     as gross_revenue
    from base
    where status = 'completed'
    group by order_date, country

)

select
    order_date,
    country,
    orders_count,
    total_quantity,
    gross_revenue
from completed_orders
order by order_date, country
