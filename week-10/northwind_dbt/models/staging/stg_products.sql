{{ config(materialized='view') }}

select productid::integer as product_id, trim(productname) as product_name, supplierid::integer as supplier_id, categoryid::integer as category_id, unit, price::numeric(10,2) as product_price from {{ source('bronze','products') }}
