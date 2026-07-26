-- =====================================================
-- Project : Retail Sales Analysis using SQL
-- Author  : Shivangi Patil
-- Database: finops_project1
-- =====================================================

USE finops_project1;
-- =====================================================
-- LEVEL 1 : BASIC BUSINESS KPIs
-- =====================================================
-- Query 1 : Total Sales by Category
SELECT category,
       SUM(sales) AS total_sales
FROM sales_data
GROUP BY category
ORDER BY total_sales DESC;

-- Query 2 : Total Profit by Category
SELECT category,
       SUM(profit) AS total_profit
FROM sales_data
GROUP BY category
ORDER BY total_profit DESC;

-- Query 3 : Number of Transactions by Category
SELECT category,
       COUNT(*) AS total_transactions
FROM sales_data
GROUP BY category
ORDER BY total_transactions DESC;

-- Query 4 : Total Sales by Region
SELECT region,
       SUM(sales) AS total_sales
FROM sales_data
GROUP BY region
ORDER BY total_sales DESC;

-- Query 5 : Total Profit by Customer Segment
SELECT segment,
       SUM(profit) AS total_profit
FROM sales_data
GROUP BY segment
ORDER BY total_profit DESC;
-- End of Level 1

-- =====================================================
-- LEVEL 2 : INTERMEDIATE BUSINESS ANALYSIS
-- =====================================================
-- Query 6 : Top 10 Sub-Categories by Total Sales
SELECT sub_category,
       SUM(sales) AS total_sales
FROM sales_data
GROUP BY sub_category
ORDER BY total_sales DESC
LIMIT 10;

-- Query 7 : States with Highest Total Profit
SELECT state,
       SUM(profit) AS total_profit
FROM sales_data
GROUP BY state
ORDER BY total_profit DESC
LIMIT 10;

-- Query 8 : Cities with Highest Total Sales
SELECT city,
       SUM(sales) AS total_sales
FROM sales_data
GROUP BY city
ORDER BY total_sales DESC
LIMIT 10;

-- Query 9 : Average Discount by Category
SELECT category,
       AVG(discount) AS average_discount
FROM sales_data
GROUP BY category
ORDER BY average_discount DESC;

-- Query 10 : Total Quantity Sold by Region
SELECT region,
       SUM(quantity) AS total_quantity
FROM sales_data
GROUP BY region
ORDER BY total_quantity DESC;
-- End of Level 2
-- =====================================================
-- LEVEL 3 : ADVANCED ANALYSIS
-- =====================================================
-- Query 11 : Top 10 Sub-Categories by Total Sales
SELECT sub_category,
       SUM(sales) AS total_sales
FROM sales_data
GROUP BY sub_category
ORDER BY total_sales DESC
LIMIT 10;

-- Query 12 : Bottom 10 Sub-Categories by Total Profit
SELECT sub_category,
       SUM(profit) AS total_profit
FROM sales_data
GROUP BY sub_category
ORDER BY total_profit ASC
LIMIT 10;

-- Query 13 : Top 10 States by Sales
SELECT state,
       SUM(sales) AS total_sales
FROM sales_data
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;
-- Query 14 : Bottom 10 States by Profit (Loss-Making States)
SELECT state,
       SUM(profit) AS total_profit
FROM sales_data
GROUP BY state
ORDER BY total_profit ASC
LIMIT 10;

-- Query 15 : Average Profit by Category
SELECT category,
       AVG(profit) AS average_profit
FROM sales_data
GROUP BY category
ORDER BY average_profit DESC;
-- End of Level 3

-- Query 16 : Profit Margin by Category (%)
SELECT category,
       SUM(sales) AS total_sales,
       SUM(profit) AS total_profit,
       ROUND((SUM(profit) * 100.0 / SUM(sales)), 2) AS profit_margin_percentage
FROM sales_data
GROUP BY category
ORDER BY profit_margin_percentage DESC;

-- Query 17 : Sales Contribution (%) by Customer Segment
SELECT
    segment,
    SUM(sales) AS total_sales,
    ROUND(
        SUM(sales) * 100.0 /
        (SELECT SUM(sales) FROM sales_data),
        2
    ) AS sales_contribution_percentage
FROM sales_data
GROUP BY segment
ORDER BY sales_contribution_percentage DESC;

-- Query 18 : Rank Categories by Total Sales
SELECT
    category,
    SUM(sales) AS total_sales,
    RANK() OVER (ORDER BY SUM(sales) DESC) AS category_rank
FROM sales_data
GROUP BY category;

-- Query 19 : Rank Sub-Categories within Each Category
SELECT
    category,
    sub_category,
    SUM(sales) AS total_sales,
    RANK() OVER (
        PARTITION BY category
        ORDER BY SUM(sales) DESC
    ) AS subcategory_rank
FROM sales_data
GROUP BY category, sub_category;

-- Query 20 : Executive Summary Report
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(discount) * 100, 2) AS average_discount_percentage,
    SUM(quantity) AS total_quantity_sold
FROM sales_data;
SELECT COUNT(*) AS total_rows
FROM sales_data;