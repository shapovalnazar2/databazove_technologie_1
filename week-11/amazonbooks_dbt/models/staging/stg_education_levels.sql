{{ config(materialized='view') }}

select
    education_id::integer as education_id,
    nullif(trim(name), '') as education_name
from {{ source('bronze', 'education_levels') }}
