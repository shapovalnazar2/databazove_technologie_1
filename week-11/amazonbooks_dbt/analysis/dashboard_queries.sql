
select rating, count(*) as ratings_count
from gold.fact_ratings
group by rating
order by rating;

select d.year, d.month, d.month_name, count(*) as ratings_count,
       round(avg(f.rating)::numeric, 2) as average_rating
from gold.fact_ratings f
join gold.dim_date d using (date_key)
group by d.year, d.month, d.month_name
order by d.year, d.month;

select b.title, b.author, count(*) as ratings_count,
       round(avg(f.rating)::numeric, 2) as average_rating
from gold.fact_ratings f
join gold.dim_book b using (book_key)
group by b.book_key, b.title, b.author
order by ratings_count desc
limit 10;
