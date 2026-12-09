{{ config(materialized='view') }}

select orderdetailid::integer as order_detail_id, orderid::integer as order_id, productid::integer as product_id, quantity::integer as quantity from {{ source('bronze','orderdetails') }}
