
-- TOP 10 PROFITABLE PRODUCTS --
SELECT product_id, product_name, ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY product_id, product_name
ORDER BY total_profit DESC
LIMIT 10;

-- TOP 10 CUSTOMERS BY SALES --
SELECT customer_name,
		ROUND(SUM(sales), 2) AS total_sales,
        COUNT(DISTINCT order_id) AS orders
FROM orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- REGION-WISE TOTAL SALES --
SELECT REGION, ROUND (SUM(sales), 2) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

-- CATEGORY-WISE AVG PROFIT -- 
SELECT category, ROUND(AVG(profit), 2) AS avg_profit
FROM orders
GROUP BY category
ORDER BY avg_profit DESC;

-- HIGHEST DISCOUNT CATEGORY -- 
SELECT category,
		ROUND(AVG(discount), 4) AS avg_discount,
        MAX(discount) AS max_discount
FROM orders
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 1;

-- ORDERS WITH NEGATIVE PROFIT -- 
SELECT order_id, order_date, customer_name, product_name, sales, 
discount, profit
FROM orders
WHERE profit < 0
ORDER BY PROFIT ASC;

-- MONTHLY SALES TREND -- 
SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month,
		ROUND(SUM(SALES), 2) AS total_sales
FROM orders
GROUP BY order_month
ORDER BY order_month;

-- MARKET-WISE REVENUE ANALYSIS --
SELECT market,
       ROUND(SUM(sales), 2) AS revenue,
       ROUND(SUM(profit), 2) AS profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 1) AS margin_pct,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(100 * SUM(sales) / (SELECT SUM(sales) FROM orders), 1) AS pct_of_total_sales
FROM orders
GROUP BY market
ORDER BY revenue DESC;

-- TOP PERFORMING SUB-CATEGORIES --
 SELECT category, sub_category,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 1) AS margin_pct
FROM orders
GROUP BY category, sub_category
ORDER BY total_profit DESC
LIMIT 10;

-- SHIP MODE USAGE ANALYSIS -- 
SELECT ship_mode,
       COUNT(*) AS line_items,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(100 * COUNT(*) / (SELECT COUNT(*) FROM orders), 1) AS pct_of_items,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(AVG(shipping_cost), 2) AS avg_shipping_cost,
       ROUND(AVG(DATEDIFF(ship_date, order_date)), 1) AS avg_days_to_ship
FROM orders
GROUP BY ship_mode
ORDER BY line_items DESC;
