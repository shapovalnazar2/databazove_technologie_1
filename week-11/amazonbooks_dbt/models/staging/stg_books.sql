{{ config(materialized='view') }}

with source_data as (
    select * from {{ source('bronze', 'books') }}
),
cleaned as (
    select
        trim(isbn) as isbn,
        nullif(trim(title), '') as title,
        nullif(trim(author), '') as author,
        case
            when trim(year) ~ '^[0-9]{1,4}$'
             and trim(year)::integer between 1000 and 2100
            then trim(year)::integer
            else null
        end as release_year,
        nullif(trim(publisher), '') as publisher
    from source_data
),
ranked as (
    select *,
        row_number() over (
            partition by isbn
            order by (title is not null) desc,
                     (author is not null) desc,
                     (publisher is not null) desc
        ) as row_num
    from cleaned
)
select isbn, title, author, release_year, publisher
from ranked
where row_num = 1
