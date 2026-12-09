{{ config(materialized='view') }}
select c.category_name, sum(f.sales_amount) as sales_amount,
       sum(f.quantity) as units_sold, count(*) as order_lines
from {{ ref('fact_orders') }} f
join {{ ref('dim_product') }} p on p.iddim_product=f.dim_product_iddim_product
join {{ ref('sdim_category') }} c on c.idsdim_category=p.sdim_category_id
group by c.category_name

