WITH monthly_revenue AS (
    SELECT
        d.month,
        d.month_name,
        p.product_id,
        p.product_name,
        SUM(f.quantity) AS total_quantity,
        SUM(f.line_total) AS total_revenue
    FROM fact_sales f
    JOIN dim_date d
        ON f.date_key = d.date_key
    JOIN dim_product p
        ON f.product_key = p.product_key
    GROUP BY
        d.month,
        d.month_name,
        p.product_id,
        p.product_name
),

ranked_products AS (
    SELECT 
        month,
        month_name,
        product_name,
        total_quantity,
        total_revenue,
        DENSE_RANK() OVER (
            PARTITION BY month
            ORDER BY total_revenue DESC
        ) AS product_rank
    FROM monthly_revenue
)
SELECT
    month,
    month_name,
    product_name,
    total_quantity,
    total_revenue,
    product_rank
FROM ranked_products
WHERE product_rank <= 3
ORDER BY  month, product_rank;