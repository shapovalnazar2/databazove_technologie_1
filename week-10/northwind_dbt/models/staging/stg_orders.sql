{{ config(materialized='view') }}

select orderid::integer as order_id, customerid::integer as customer_id, employeeid::integer as employee_id, orderdate::timestamp as order_datetime, orderdate::date as order_date, orderdate::time as order_time, shipperid::integer as shipper_id from {{ source('bronze','orders') }}
