{{ config(materialized='table') }}
select row_number() over(order by city, postal_code)::int as idsdim_city,
       city as city_name, postal_code
from (select distinct city, postal_code from {{ ref('stg_customers') }}) c

