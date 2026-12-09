-- Making changes to 2 records and validating their presence in the tables.
START TRANSACTION;

-- Expire the existing customer record
UPDATE dim_customer
SET
    valid_to = '2026-02-01',
    is_current = FALSE
WHERE customer_id = 'C001'
    AND is_current = TRUE
    AND valid_from < '2026-02-01';

-- Insert the new customer record
INSERT INTO dim_customer (
    customer_id,
    first_name,
    last_name,
    address,
    city,
    state,
    region,
    valid_from,
    valid_to,
    is_current
)
VALUES (
    'C001',
    'John',
    'Smith',
    '1200 Main Street',
    'Dallas',
    'Texas',
    'Southwest',
    '2026-02-01',
    NULL,
    TRUE
);

COMMIT;

START TRANSACTION;

UPDATE dim_customer
SET
    valid_to = '2026-03-01',
    is_current = FALSE
WHERE customer_id = 'C003'
    AND is_current = TRUE
    AND valid_from < '2026-03-01';
INSERT INTO dim_customer (
    customer_id,
    first_name,
    last_name,
    address,
    city,
    state,
    region,
    valid_from,
    valid_to,
    is_current
)
VALUES (
    'C003',
    'Michael',
    'Brown',
    '250 Lake Avenue',
    'Seattle',
    'Washington',
    'Northwest',
    '2026-03-01',
    NULL,
    TRUE
);

COMMIT;

-- validate SCD_Type2 implementation
-- check to see if both records are there for both changed records
SELECT
    customer_key,
    customer_id,
    first_name,
    last_name,
    city,
    region,
    valid_from,
    valid_to,
    is_current
FROM dim_customer
WHERE customer_id IN ('C001', 'C003')
ORDER BY customer_id, valid_from;

-- check counts
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customer_id) AS unique_customers,
    SUM(is_current = TRUE) AS current_records,
    SUM(is_current = FALSE) AS historical_records
FROM dim_customer;

