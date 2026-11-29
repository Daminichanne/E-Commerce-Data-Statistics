-- E-Commerce / Supply Chain Analytics (SQLite-compatible)
-- Import data/cleaned_ecommerce_orders.csv as table: ecommerce_orders

-- 1. Overall KPIs
SELECT COUNT(*) AS order_items, COUNT(DISTINCT order_id) AS unique_orders,
       ROUND(SUM(sales),2) AS total_sales,
       ROUND(SUM(order_profit_per_order),2) AS total_profit,
       ROUND(AVG(sales),2) AS avg_sales_per_item
FROM ecommerce_orders;

-- 2. Monthly sales and profit trend
SELECT strftime('%Y-%m', order_date_dateorders) AS month,
       ROUND(SUM(sales),2) AS sales, ROUND(SUM(order_profit_per_order),2) AS profit
FROM ecommerce_orders GROUP BY month ORDER BY month;

-- 3. Best-selling product categories
SELECT category_name, SUM(order_item_quantity) AS units,
       ROUND(SUM(sales),2) AS sales, ROUND(SUM(order_profit_per_order),2) AS profit
FROM ecommerce_orders GROUP BY category_name ORDER BY sales DESC;

-- 4. Regional performance
SELECT order_region, ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(order_profit_per_order),2) AS profit,
       COUNT(DISTINCT order_id) AS orders
FROM ecommerce_orders GROUP BY order_region ORDER BY sales DESC;

-- 5. Delivery performance
SELECT delivery_status, COUNT(*) AS order_items,
       ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM ecommerce_orders),2) AS pct
FROM ecommerce_orders GROUP BY delivery_status ORDER BY order_items DESC;

-- 6. Late delivery risk by shipping mode
SELECT shipping_mode, COUNT(*) AS order_items,
       ROUND(100.0*AVG(is_late_delivery),2) AS late_rate_pct,
       ROUND(AVG(shipping_delay_days),2) AS avg_delay_days
FROM ecommerce_orders GROUP BY shipping_mode ORDER BY late_rate_pct DESC;

-- 7. Customer segment performance
SELECT customer_segment, COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(sales),2) AS sales, ROUND(SUM(order_profit_per_order),2) AS profit
FROM ecommerce_orders GROUP BY customer_segment ORDER BY sales DESC;

-- 8. Payment type analysis
SELECT type AS payment_type, COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(sales),2) AS sales
FROM ecommerce_orders GROUP BY type ORDER BY sales DESC;

-- 9. Most profitable products
SELECT product_name, ROUND(SUM(order_profit_per_order),2) AS profit,
       ROUND(SUM(sales),2) AS sales
FROM ecommerce_orders GROUP BY product_name ORDER BY profit DESC LIMIT 10;

-- 10. Discount impact
SELECT CASE WHEN order_item_discount_rate < 0.05 THEN 'Under 5%'
            WHEN order_item_discount_rate < 0.15 THEN '5% to under 15%'
            WHEN order_item_discount_rate < 0.25 THEN '15% to under 25%'
            ELSE '25% and above' END AS discount_band,
       COUNT(*) AS order_items, ROUND(SUM(sales),2) AS sales,
       ROUND(AVG(order_profit_per_order),2) AS avg_profit
FROM ecommerce_orders GROUP BY discount_band ORDER BY discount_band;
