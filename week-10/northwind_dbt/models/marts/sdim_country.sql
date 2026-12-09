{{ config(materialized='table') }}
select row_number() over(order by country)::int as idsdim_country, country as country_name
from (select distinct country from {{ ref('stg_customers') }} where country is not null) c

