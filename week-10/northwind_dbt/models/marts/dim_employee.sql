{{ config(materialized='table') }}
select employee_id as iddim_employee, first_name as firstname,
       last_name as lastname, birth_date as birthdate
from {{ ref('stg_employees') }}

