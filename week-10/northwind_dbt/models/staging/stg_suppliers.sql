{{ config(materialized='view') }}

select supplierid::integer as supplier_id, trim(suppliername) as supplier_name, contactname as contact_name, address, city, postalcode as postal_code, country, phone from {{ source('bronze','suppliers') }}
