{{ config(materialized='table') }}
select
    od.order_detail_id as idfact_orders,
    od.quantity,
    p.product_unit,
    (od.quantity * p.product_price)::numeric(10,2) as sales_amount,
    t.iddim_time as dim_time_iddim_time,
    p.iddim_product as dim_product_iddim_product,
    d.iddim_date as dim_date_iddim_date,
    c.idtable1 as dim_customer_idtable1,
    e.iddim_employee as dim_employee_iddim_employee,
    s.iddim_shipper as dim_shipper_iddim_shipper,
    od.order_detail_id
from {{ ref('stg_orderdetails') }} od
join {{ ref('stg_orders') }} o on o.order_id = od.order_id
join {{ ref('dim_time') }} t
  on t.iddim_time = (extract(hour from o.order_time)::int * 10000
                   + extract(minute from o.order_time)::int * 100
                   + extract(second from o.order_time)::int)
join {{ ref('dim_product') }} p on p.iddim_product = od.product_id
join {{ ref('dim_date') }} d on d.iddim_date = to_char(o.order_date,'YYYYMMDD')::int
join {{ ref('dim_customer') }} c on c.idtable1 = o.customer_id
join {{ ref('dim_employee') }} e on e.iddim_employee = o.employee_id
join {{ ref('dim_shipper') }} s on s.iddim_shipper = o.shipper_id

