{{ config(materialized='table') }}
select distinct
    to_char(o.order_date,'YYYYMMDD')::int as iddim_date,
    extract(day from o.order_date)::int as day,
    extract(isodow from o.order_date)::int as weekday,
    extract(year from o.order_date)::int as year,
    (extract(year from o.order_date)::int * 100 + extract(month from o.order_date)::int)::int as sdim_month_id
from {{ ref('stg_orders') }} o

