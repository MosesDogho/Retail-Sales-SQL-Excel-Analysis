-- RETAIL SALES PERFORMANCE ANALYSIS
-- SQL to Excel Dashboard Project
-- Dataset: 30 fictional retail sales transactions
-- Tool: DB Browser for SQLite

-- 1. Transaction revenue
SELECT *,
       units_sold * unit_price AS revenue
FROM Retail_Sales_Data;

-- 2. Revenue by region
SELECT region,
       SUM(units_sold) AS total_units,
       SUM(units_sold * unit_price) AS total_revenue
FROM Retail_Sales_Data
GROUP BY region
ORDER BY total_revenue DESC;

-- 3. Revenue by product
SELECT product,
       SUM(units_sold) AS total_units,
       SUM(units_sold * unit_price) AS total_revenue
FROM Retail_Sales_Data
GROUP BY product
ORDER BY total_revenue DESC;

-- 4. Salesperson performance by volume
SELECT salesperson,
       SUM(units_sold) AS total_units,
       SUM(units_sold * unit_price) AS total_revenue
FROM Retail_Sales_Data
GROUP BY salesperson
ORDER BY total_units DESC;

-- 5. Salesperson performance by revenue
SELECT salesperson,
       SUM(units_sold) AS total_units,
       SUM(units_sold * unit_price) AS total_revenue
FROM Retail_Sales_Data
GROUP BY salesperson
ORDER BY total_revenue DESC;