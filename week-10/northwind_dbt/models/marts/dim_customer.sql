{{ config(materialized='table') }}
select c.customer_id as idtable1, c.customer_name, c.contact_name,
       co.idsdim_country as sdim_country_id,
       ci.idsdim_city as sdim_city_id
from {{ ref('stg_customers') }} c
left join {{ ref('sdim_country') }} co on co.country_name = c.country
left join {{ ref('sdim_city') }} ci
  on ci.city_name is not distinct from c.city
 and ci.postal_code is not distinct from c.postal_code

