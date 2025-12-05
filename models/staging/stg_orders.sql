with source as (

    select
        order_id,
        customer_id,
        product_id,
        order_datetime,
        quantity,
        unit_price,
        status
    from {{ source('raw', 'ORDERS_RAW') }}

),

cleaned as (

    select
        order_id,
        customer_id,
        product_id,
        order_datetime::timestamp as order_ts,
        date_trunc('day', order_datetime)::date as order_date,
        quantity::int as quantity,
        unit_price::float as unit_price,
        quantity::int * unit_price::float as revenue,
        upper(status) as status
    from source

)

select * from cleaned
