WITH customer_orders AS (
    SELECT
        c.customer_id,
        COUNT(DISTINCT f.order_id) AS total_orders
    FROM fact_sales f
    JOIN dim_customer c
        ON f.customer_key = c.customer_key
    GROUP BY c.customer_id
)
SELECT
    COUNT(*) AS purchasing_customers,
    SUM(
        CASE
            WHEN total_orders >= 2 THEN 1
            ELSE 0
        END
    ) AS repeat_customers,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN total_orders >= 2 THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS repeat_customer_rate
FROM customer_orders;