{{ config(materialized='table') }}
select category_id as idsdim_category, category_name
from {{ ref('stg_categories') }}

