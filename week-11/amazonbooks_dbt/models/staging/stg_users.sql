{{ config(materialized='view') }}

select
    user_id::integer as user_id,
    nullif(trim(fname), '') as first_name,
    nullif(trim(lname), '') as last_name,
    age::integer as age,
    nullif(trim(gender), '') as gender,
    occupation_id::integer as occupation_id,
    education_id::integer as education_id
from {{ source('bronze', 'users') }}
where user_id is not null
