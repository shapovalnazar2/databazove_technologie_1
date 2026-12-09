{{ config(materialized='view') }}
select c.customer_name, sum(f.sales_amount) as sales_amount,
       count(distinct f.idfact_orders) as orders_count,
       sum(f.quantity) as units_sold
from {{ ref('fact_orders') }} f
join {{ ref('dim_customer') }} c on c.idtable1=f.dim_customer_idtable1
group by c.customer_name
order by sales_amount desc
limit 10

