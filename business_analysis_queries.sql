-- E-Commerce Growth Intelligence
-- Business-focused SQL analysis

-- 1. Monthly revenue and profit
SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(revenue) AS revenue,
    SUM(profit) AS profit,
    SUM(profit) / NULLIF(SUM(revenue),0) * 100 AS profit_margin_pct
FROM orders
GROUP BY 1
ORDER BY 1;

-- 2. Top 10 customers by revenue
SELECT customer_id,
       COUNT(DISTINCT order_id) AS orders,
       SUM(revenue) AS revenue,
       SUM(profit) AS profit
FROM orders
GROUP BY customer_id
ORDER BY revenue DESC
LIMIT 10;

-- 3. Repeat customers
SELECT customer_id, COUNT(DISTINCT order_id) AS order_count
FROM orders
GROUP BY customer_id
HAVING COUNT(DISTINCT order_id) > 1
ORDER BY order_count DESC;

-- 4. Category profitability
SELECT p.category,
       SUM(o.revenue) AS revenue,
       SUM(o.profit) AS profit,
       SUM(o.profit)/NULLIF(SUM(o.revenue),0)*100 AS margin_pct
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY profit DESC;

-- 5. Product performance matrix
SELECT p.product_id, p.product_name, p.category,
       SUM(o.revenue) AS revenue,
       SUM(o.profit) AS profit,
       AVG(o.discount_pct) AS avg_discount_pct,
       AVG(o.returned)*100 AS return_rate_pct
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY profit DESC;

-- 6. Discount effectiveness
SELECT discount_pct,
       COUNT(*) AS orders,
       SUM(revenue) AS revenue,
       SUM(profit) AS profit,
       SUM(profit)/NULLIF(SUM(revenue),0)*100 AS margin_pct
FROM orders
GROUP BY discount_pct
ORDER BY discount_pct;

-- 7. Customer value
SELECT customer_id,
       COUNT(DISTINCT order_id) AS frequency,
       SUM(revenue) AS monetary_value,
       MAX(order_date) AS last_purchase
FROM orders
GROUP BY customer_id
ORDER BY monetary_value DESC;

-- 8. State performance
SELECT c.state,
       COUNT(DISTINCT o.customer_id) AS customers,
       SUM(o.revenue) AS revenue,
       SUM(o.profit) AS profit
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.state
ORDER BY revenue DESC;

-- 9. Acquisition channel economics
SELECT acquisition_channel,
       COUNT(DISTINCT customer_id) AS customers,
       SUM(revenue) AS revenue,
       SUM(profit) AS profit
FROM orders
GROUP BY acquisition_channel
ORDER BY revenue DESC;

-- 10. Payment method performance
SELECT payment_method,
       COUNT(*) AS orders,
       SUM(revenue) AS revenue,
       AVG(revenue) AS avg_order_value
FROM orders
GROUP BY payment_method
ORDER BY revenue DESC;
