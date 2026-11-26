USE ev_demand_db;
SHOW TABLES;
SELECT COUNT(*) AS total_records
FROM ev_sales_raw;
SELECT *
FROM ev_sales_raw
LIMIT 10;
SELECT
    MIN(date_text) AS first_date,
    MAX(date_text) AS last_date
FROM ev_sales_raw;