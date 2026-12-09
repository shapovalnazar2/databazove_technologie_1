{{ config(materialized='table') }}
with q as (
 select distinct extract(year from order_date)::int as year,
        extract(quarter from order_date)::int as quarter
 from {{ ref('stg_orders') }}
)
select (year * 10 + quarter)::int as idsdim_quarter,
       'Q' || quarter::text || ' ' || year::text as quarter_name,
       year, quarter
from q

