-- ============================================================
-- Credit Card Default & Collections Risk Analysis
-- SQL queries (SQLite)
-- Author: Lakshya Srivastava
--
-- Table: customers (30,000 credit card customers)
-- Key columns: pay_0 (latest repayment status), default_flag (1 = default),
--              collections_segment, age_group
-- The table is created in the Python notebook with df.to_sql("customers", ...)
-- ============================================================


-- 1. Overall portfolio
SELECT COUNT(*) AS customers,
       SUM(default_flag) AS defaults,
       ROUND(100.0 * SUM(default_flag) / COUNT(*), 2) AS default_rate_pct
FROM customers;


-- 2. Default rate by latest repayment status
SELECT pay_0,
       COUNT(*) AS customers,
       SUM(default_flag) AS defaults,
       ROUND(100.0 * AVG(default_flag), 2) AS default_rate_pct
FROM customers
GROUP BY pay_0
ORDER BY pay_0;


-- 3. Default rate by collections segment
SELECT collections_segment,
       COUNT(*) AS customers,
       ROUND(100.0 * AVG(default_flag), 2) AS default_rate_pct
FROM customers
GROUP BY collections_segment
ORDER BY default_rate_pct DESC;


-- 4. Default rate by age band
SELECT age_group,
       COUNT(*) AS customers,
       ROUND(100.0 * AVG(default_flag), 2) AS default_rate_pct
FROM customers
GROUP BY age_group
ORDER BY age_group;
