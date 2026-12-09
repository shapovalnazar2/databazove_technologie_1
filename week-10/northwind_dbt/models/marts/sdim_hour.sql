{{ config(materialized='table') }}
select h as idhour,
       case when h < 12 then 'AM' else 'PM' end::varchar(45) as am_pm
from generate_series(0,23) as g(h)

