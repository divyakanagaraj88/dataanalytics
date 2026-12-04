-- Week 2: SQL for Data Analysis
-- Dataset: sales_data.csv
-- Import the CSV into SQLite and name the table: sales

-- 1. Display all records
SELECT * FROM sales;

-- 2. Basic sales summary
SELECT
    COUNT(*) AS total_records,
    SUM(total_price) AS total_revenue,
    AVG(total_price) AS average_order_value
FROM sales;

-- 3. Top 10 customers by total spending
SELECT
    customer_name,
    SUM(total_price) AS total_spent
FROM sales
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 10;

-- 4. Average order value
SELECT AVG(total_price) AS average_order_value
FROM sales;

-- 5. Revenue by product category
SELECT
    category,
    SUM(total_price) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

-- 6. Sales by region
SELECT
    region,
    SUM(total_price) AS total_sales
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

-- 7. Orders above 10,000
SELECT *
FROM sales
WHERE total_price > 10000;

-- 8. Categorise orders using CASE
SELECT
    order_id,
    customer_name,
    total_price,
    CASE
        WHEN total_price >= 10000 THEN 'High'
        WHEN total_price >= 5000 THEN 'Medium'
        ELSE 'Low'
    END AS order_category
FROM sales;

-- 9. Customers whose total spending is greater than
-- the average individual order value
SELECT
    customer_name,
    SUM(total_price) AS total_spent
FROM sales
GROUP BY customer_name
HAVING SUM(total_price) > (
    SELECT AVG(total_price) FROM sales
)
ORDER BY total_spent DESC;

-- 10. JOIN practice: create a small region lookup table
CREATE TABLE IF NOT EXISTS regions (
    region TEXT PRIMARY KEY,
    region_manager TEXT
);

INSERT OR IGNORE INTO regions (region, region_manager) VALUES
    ('North', 'Manager A'),
    ('South', 'Manager B'),
    ('East', 'Manager C'),
    ('West', 'Manager D');

SELECT
    sales.customer_name,
    sales.region,
    regions.region_manager
FROM sales
INNER JOIN regions
    ON sales.region = regions.region;
