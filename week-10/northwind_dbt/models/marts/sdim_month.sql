{{ config(materialized='table') }}
with m as (
 select distinct extract(year from order_date)::int as year,
        extract(month from order_date)::int as month
 from {{ ref('stg_orders') }}
)
select (year * 100 + month)::int as idsdim_month,
       to_char(make_date(year,month,1),'FMMonth') as monthname,
       month,
       (year * 10 + extract(quarter from make_date(year,month,1))::int)::int as sdim_quarter_id
from m

