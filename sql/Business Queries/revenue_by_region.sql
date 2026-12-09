SELECT
    c.region,
    SUM(f.line_total) AS total_revenue
FROM fact_sales f
JOIN dim_customer c
    ON f.customer_key = c.customer_key
GROUP BY c.region
ORDER BY total_revenue DESC;