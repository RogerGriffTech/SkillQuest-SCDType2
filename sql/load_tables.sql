-- Inserteing a small series for dates
INSERT INTO dim_date (
    date_key,
    full_date,
    day,
    month,
    month_name,
    quarter,
    year
)
WITH RECURSIVE date_series AS (
    SELECT CAST('2026-01-01' AS DATE) AS full_date -- start the date_series at Jan 1, 2026

    UNION ALL

    SELECT DATE_ADD(full_date, INTERVAL 1 DAY)
    FROM date_series
    WHERE full_date < '2026-03-31' -- end date_series at March 31, 2026 -> 90 days
)
SELECT
    CAST(DATE_FORMAT(full_date, '%Y%m%d') AS UNSIGNED),
    full_date,
    DAY(full_date),
    MONTH(full_date),
    MONTHNAME(full_date),
    QUARTER(full_date),
    YEAR(full_date)
FROM date_series;

-- Filling the rest of the dim_tables
INSERT INTO dim_product (
    product_id,
    product_name,
    category,
    brand
)
VALUES
    ('P001', 'Whole Milk - 1 Gallon', 'Dairy', 'DairyPure'),
    ('P002', 'White Bread', 'Bakery', 'Wonder'),
    ('P003', 'Large Eggs - 12 Count', 'Dairy', 'Egglands Best'),
    ('P004', 'Bananas - 1 lb', 'Produce', 'Chiquita'),
    ('P005', 'Chicken Breast - 1 lb', 'Meat', 'Tyson'),
    ('P006', 'Orange Juice - 52 oz', 'Beverages', 'Tropicana'),
    ('P007', 'Spaghetti - 16 oz', 'Pantry', 'Barilla'),
    ('P008', 'Tomato Sauce - 24 oz', 'Pantry', 'Prego'),
    ('P009', 'Potato Chips - 8 oz', 'Snacks', 'Lays'),
    ('P010', 'Vanilla Ice Cream - 48 oz', 'Frozen Foods', 'Breyers');

INSERT INTO dim_store (
    store_id,
    store_name,
    city,
    state,
    region
)
VALUES
    ('S001', 'Fresh Market - Atlanta', 'Atlanta', 'Georgia', 'Southeast'),
    ('S002', 'Fresh Market - Dallas', 'Dallas', 'Texas', 'Southwest'),
    ('S003', 'Fresh Market - Chicago', 'Chicago', 'Illinois', 'Midwest'),
    ('S004', 'Fresh Market - Seattle', 'Seattle', 'Washington', 'Northwest');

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
VALUES
    ('C001', 'John', 'Smith', '101 Oak Street',
     'Atlanta', 'Georgia', 'Southeast',
     '2026-01-01', NULL, TRUE),

    ('C002', 'Sarah', 'Johnson', '202 Pine Street',
     'Dallas', 'Texas', 'Southwest',
     '2026-01-01', NULL, TRUE),

    ('C003', 'Michael', 'Brown', '303 Maple Avenue',
     'Chicago', 'Illinois', 'Midwest',
     '2026-01-01', NULL, TRUE),

    ('C004', 'Emily', 'Davis', '404 Cedar Lane',
     'Seattle', 'Washington', 'Northwest',
     '2026-01-01', NULL, TRUE),

    ('C005', 'James', 'Wilson', '505 Elm Street',
     'Atlanta', 'Georgia', 'Southeast',
     '2026-01-01', NULL, TRUE),

    ('C006', 'Jessica', 'Taylor', '606 Birch Avenue',
     'Dallas', 'Texas', 'Southwest',
     '2026-01-01', NULL, TRUE),

    ('C007', 'Daniel', 'Anderson', '707 Willow Lane',
     'Chicago', 'Illinois', 'Midwest',
     '2026-01-01', NULL, TRUE),

    ('C008', 'Ashley', 'Thomas', '808 Spruce Street',
     'Seattle', 'Washington', 'Northwest',
     '2026-01-01', NULL, TRUE);
