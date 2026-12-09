{{ config(materialized='table') }}
with times as (
 select distinct order_time,
        extract(hour from order_time)::int as hour,
        extract(minute from order_time)::int as minute,
        extract(second from order_time)::int as second
 from {{ ref('stg_orders') }}
),
mapped as (
 select *,
   case when hour < 6 then 1 when hour < 12 then 2
        when hour < 18 then 3 else 4 end as day_part_id
 from times
)
select (hour * 10000 + minute * 100 + second)::int as iddim_time,
       second, minute, hour,
       day_part_id as sdim_day_part_id,
       hour as sdim_hour_id
from mapped

