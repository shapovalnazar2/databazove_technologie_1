# Reporting – SQL dotazy a interpretácie

Dotazy sú určené na spustenie v pgAdmin Query Tool po úspešnom `dbt run`.

## Graf 1 – Mesačný vývoj tržieb
```sql
SELECT year, month, monthname, sales_amount, units_sold, order_lines
FROM reporting.rpt_sales_by_month
ORDER BY year, month;
```
**Interpretácia:** Graf ukazuje mesačné tržby z objednaných položiek. Umožňuje identifikovať sezónnosť a mesiace s vyšším alebo nižším predajom. Tržba je vypočítaná ako množstvo krát jednotková cena produktu.

## Graf 2 – Tržby podľa kategórie produktov
```sql
SELECT category_name, sales_amount, units_sold
FROM reporting.rpt_sales_by_category
ORDER BY sales_amount DESC;
```
**Interpretácia:** Porovnáva kategórie podľa celkovej hodnoty predaja a počtu predaných kusov. Vysoké tržby pri nižšom počte kusov môžu signalizovať drahšie produkty.

## Graf 3 – TOP 10 zákazníkov podľa tržieb
```sql
SELECT customer_name, sales_amount, orders_count, units_sold
FROM reporting.rpt_top_customers
ORDER BY sales_amount DESC;
```
**Interpretácia:** Zobrazuje desať zákazníkov s najvyššou hodnotou nakúpeného tovaru. Pomáha určiť najvýznamnejších zákazníkov z pohľadu tržieb.
