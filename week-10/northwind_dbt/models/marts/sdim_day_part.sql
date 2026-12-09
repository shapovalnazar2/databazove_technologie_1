{{ config(materialized='table') }}
select 1 as idday_part, 'Night'::varchar(45) as part_of_the_day
union all select 2, 'Morning'
union all select 3, 'Afternoon'
union all select 4, 'Evening'

