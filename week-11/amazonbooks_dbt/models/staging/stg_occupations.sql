{{ config(materialized='view') }}

select
    occupation_id::integer as occupation_id,
    nullif(trim(name), '') as occupation_name
from {{ source('bronze', 'occupations') }}
