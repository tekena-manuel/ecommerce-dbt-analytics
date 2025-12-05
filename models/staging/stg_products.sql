with source as (

    select
        product_id,
        product_name,
        category,
        unit_price
    from {{ source('raw', 'PRODUCTS_RAW') }}

),

cleaned as (

    select
        product_id,
        product_name,
        category,
        unit_price::float as unit_price
    from source

)

select * from cleaned

