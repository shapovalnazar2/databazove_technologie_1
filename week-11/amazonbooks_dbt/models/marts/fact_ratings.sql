{{ config(materialized='table') }}

select
    r.rating_id,
    r.rating_id as rating_fact_key,
    r.user_id as user_key,
    r.isbn as book_key,
    to_char(r.rating_date, 'YYYYMMDD')::integer as date_key,
    r.rating,
    1::integer as rating_count,
    r.rated_at
from {{ ref('stg_ratings') }} r
inner join {{ ref('dim_user') }} u
    on r.user_id = u.user_id
inner join {{ ref('dim_book') }} b
    on r.isbn = b.isbn
inner join {{ ref('dim_date') }} d
    on to_char(r.rating_date, 'YYYYMMDD')::integer = d.date_key
