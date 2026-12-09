{{ config(materialized='view') }}

select categoryid::integer as category_id, trim(categoryname) as category_name, description from {{ source('bronze','categories') }}
