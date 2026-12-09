{{ config(materialized='table') }}
select shipper_id as iddim_shipper, shipper_name
from {{ ref('stg_shippers') }}

