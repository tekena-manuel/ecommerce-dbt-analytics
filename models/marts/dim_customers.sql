with customers as (

    select * from {{ ref('stg_customers') }}

)

select
    customer_id,
    first_name,
    last_name,
    email,
    country,
    created_ts,
    year(created_ts) as signup_year
from customers

