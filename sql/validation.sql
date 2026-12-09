-- Baseline count
SELECT count(*) AS cnt
FROM fact_sales;

-- count after joining all tables
SELECT COUNT(*) AS joined_row_count
FROM fact_sales f
JOIN dim_date d
    ON f.date_key = d.date_key
JOIN dim_product p
    ON f.product_key = p.product_key
JOIN dim_store s
    ON f.store_key = s.store_key
JOIN dim_customer c
    ON f.customer_key = c.customer_key;