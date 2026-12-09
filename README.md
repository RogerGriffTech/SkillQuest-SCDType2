# Learning objective
Design and build a small star schema with a Slowly Changing Dimension Type 2, and prove it answers business questions correctly.

# Expected findings
1) Star schema diagram: fact_sales at order-line grain, with dim_date, dim_product, dim_store and dim_customer.
2) The grain stated, and the reason for choosing it.
3) dim_customer as SCD Type 2 (surrogate key, valid_from, valid_to, is_current), loaded with at least one address change.
4) SQL for 3 business questions: revenue by region at the time of sale, top products by month, repeat-customer rate.
5) A check that joining the fact to the dimensions does not change the fact row count.
6) Diagram, DDL, load SQL and query results.

# Grading rubric · up to 35 XP
- Correct grain and star design: 10
- Working SCD Type 2 with surrogate keys: 10
- Correct business queries: 10
- Fan-out check and explanation: 5
