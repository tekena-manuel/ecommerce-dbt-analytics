with orders as (
    select * from {{ ref('stg_orders') }}
),

customers as (
    select * from {{ ref('dim_customers') }}
),

joined as (

    select
        o.order_id,
        o.order_ts,
        o.order_date,
        o.customer_id,
        c.country,
        o.product_id,
        o.quantity,
        o.unit_price,
        o.revenue,
        o.status
    from orders o
    left join customers c using (customer_id)

)

select * from joined
