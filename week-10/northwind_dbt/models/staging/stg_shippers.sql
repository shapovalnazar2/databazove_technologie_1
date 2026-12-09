{{ config(materialized='view') }}

select shipperid::integer as shipper_id, trim(shippername) as shipper_name, phone from {{ source('bronze','shippers') }}
