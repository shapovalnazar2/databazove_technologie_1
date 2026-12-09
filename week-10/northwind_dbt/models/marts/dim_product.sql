{{ config(materialized='table') }}
select p.product_id as iddim_product, p.product_name, p.unit as product_unit,
       p.product_price,
       p.category_id as sdim_category_id,
       p.supplier_id as sdim_supplier_id
from {{ ref('stg_products') }} p

