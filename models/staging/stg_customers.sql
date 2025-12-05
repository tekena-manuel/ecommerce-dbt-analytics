with source as (

    select
        customer_id,
        first_name,
        last_name,
        email,
        country,
        created_at
    from {{ source('raw', 'CUSTOMERS_RAW') }}

),

cleaned as (

    select
        customer_id,
        initcap(first_name) as first_name,
        initcap(last_name) as last_name,
        lower(email) as email,
        upper(country) as country,
        created_at::timestamp as created_ts
    from source

)

select * from cleaned
