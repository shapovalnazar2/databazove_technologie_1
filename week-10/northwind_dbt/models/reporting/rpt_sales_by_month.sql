{{ config(materialized='view') }}
select q.year, m.month, m.monthname, sum(f.sales_amount) as sales_amount,
       sum(f.quantity) as units_sold, count(*) as order_lines
from {{ ref('fact_orders') }} f
join {{ ref('dim_date') }} d on d.iddim_date=f.dim_date_iddim_date
join {{ ref('sdim_month') }} m on m.idsdim_month=d.sdim_month_id
join {{ ref('sdim_quarter') }} q on q.idsdim_quarter=m.sdim_quarter_id
group by q.year,m.month,m.monthname

