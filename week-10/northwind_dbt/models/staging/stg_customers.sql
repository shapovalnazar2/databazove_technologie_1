{{ config(materialized='view') }}

select customerid::integer as customer_id, trim(customername) as customer_name, contactname as contact_name, address, trim(city) as city, postalcode as postal_code, trim(country) as country from {{ source('bronze','customers') }}
