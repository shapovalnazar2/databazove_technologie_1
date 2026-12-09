{{ config(materialized='view') }}

select
    rating_id::bigint as rating_id,
    trim(isbn) as isbn,
    user_id::integer as user_id,
    rating::integer as rating,
    datetime::timestamp as rated_at,
    cast(datetime as date) as rating_date
from {{ source('bronze', 'ratings') }}
where rating between 1 and 5
