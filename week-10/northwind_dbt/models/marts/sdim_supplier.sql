{{ config(materialized='table') }}
select supplier_id as idsdim_supplier, contact_name, city, country
from {{ ref('stg_suppliers') }}

