{{ config(materialized='table') }}

select
    isbn as book_key,
    isbn,
    title,
    author,
    release_year,
    publisher
from {{ ref('stg_books') }}
