-- revenue_by_country
-- Grain: one row per country

with base as (

    select
        order_id,
        country,
        quantity,
        unit_price,
        status
    from {{ ref('fct_orders') }}

),

completed_orders as (

    select
        country,
        count(distinct order_id)       as orders_count,
        sum(quantity)                  as total_quantity,
        sum(quantity * unit_price)     as gross_revenue
    from base
    where status = 'completed'
    group by country

)

select
    country,
    orders_count,
    total_quantity,
    gross_revenue
from completed_orders
order by gross_revenue desc
