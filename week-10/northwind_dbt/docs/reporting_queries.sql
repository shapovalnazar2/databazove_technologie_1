
SELECT year, month, monthname, sales_amount, units_sold, order_lines
FROM reporting.rpt_sales_by_month
ORDER BY year, month;

SELECT category_name, sales_amount, units_sold
FROM reporting.rpt_sales_by_category
ORDER BY sales_amount DESC;

SELECT customer_name, sales_amount, orders_count, units_sold
FROM reporting.rpt_top_customers
ORDER BY sales_amount DESC;
