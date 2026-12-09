{{ config(materialized='table') }}

select
    u.user_id as user_key,
    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    case
        when u.age between 18 and 24 then '18-24'
        when u.age between 25 and 34 then '25-34'
        when u.age between 35 and 44 then '35-44'
        when u.age between 45 and 54 then '45-54'
        when u.age between 55 and 64 then '55-64'
        else '65+'
    end as age_group,
    u.gender,
    u.occupation_id,
    o.occupation_name,
    u.education_id,
    e.education_name
from {{ ref('stg_users') }} u
left join {{ ref('stg_occupations') }} o using (occupation_id)
left join {{ ref('stg_education_levels') }} e using (education_id)
