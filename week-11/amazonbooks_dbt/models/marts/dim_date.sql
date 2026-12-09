{{ config(materialized='table') }}

with dates as (
    select distinct rating_date
    from {{ ref('stg_ratings') }}
)
select
    to_char(rating_date, 'YYYYMMDD')::integer as date_key,
    rating_date as full_date,
    extract(year from rating_date)::integer as year,
    extract(quarter from rating_date)::integer as quarter,
    extract(month from rating_date)::integer as month,
    to_char(rating_date, 'FMMonth') as month_name,
    extract(day from rating_date)::integer as day_of_month,
    extract(isodow from rating_date)::integer as day_of_week
from dates
