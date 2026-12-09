{{ config(materialized='view') }}

select employeeid::integer as employee_id, trim(lastname) as last_name, trim(firstname) as first_name, birthdate::date as birth_date, photo, notes from {{ source('bronze','employees') }}
