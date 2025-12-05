\# E-commerce dbt Analytics



End-to-end analytics project using \*\*dbt\*\* and \*\*Snowflake\*\* to model an e-commerce dataset.



\## Project Overview



This project models raw e-commerce data into clean analytics layers:



\- \*\*RAW\*\*: `CUSTOMERS\_RAW`, `ORDERS\_RAW`, `PRODUCTS\_RAW`

\- \*\*Staging\*\*: `stg\_customers`, `stg\_orders`, `stg\_products`

\- \*\*Dimensions / Facts\*\*:

&nbsp; - `dim\_customers`

&nbsp; - `fct\_orders`



\- \*\*Marts\*\*:

&nbsp; - `orders\_daily\_summary` – daily gross revenue \& order volume

&nbsp; - `revenue\_by\_country` – revenue aggregated by customer country



\## Tech Stack



\- dbt (Core)

\- Snowflake (WAREHOUSE: `COMPUTE\_WH`, DB: `ECOMMERCE`, SCHEMA: `ANALYTICS`)

\- Windows / PowerShell



\## How to Run



```bash

\# from this folder

dbt debug

dbt run

dbt test



