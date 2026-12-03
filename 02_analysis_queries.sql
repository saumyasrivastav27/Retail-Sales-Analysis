
USE retail_analytics;

-- q01: headline KPIs
SELECT ROUND(SUM(revenue), 0)                            AS total_revenue,
       ROUND(SUM(profit), 0)                             AS total_profit,
       ROUND(100.0 * SUM(profit) / SUM(revenue), 2)      AS profit_margin_pct,
       COUNT(DISTINCT order_id)                          AS total_orders,
       COUNT(DISTINCT customer_id)                       AS active_customers,
       ROUND(SUM(revenue) / COUNT(DISTINCT order_id), 2) AS avg_order_value,
       SUM(quantity)                                     AS units_sold
FROM vw_sales;

WITH monthly AS (
    SELECT order_ym, SUM(revenue) AS revenue FROM vw_sales GROUP BY order_ym
)
SELECT order_ym,
       ROUND(revenue, 0)                                                              AS revenue,
       ROUND(LAG(revenue) OVER (ORDER BY order_ym), 0)                                AS prev_month_revenue,
       ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY order_ym))
             / LAG(revenue) OVER (ORDER BY order_ym), 1)                              AS mom_growth_pct,
       ROUND(SUM(revenue) OVER (ORDER BY order_ym), 0)                                AS cumulative_revenue
FROM monthly
ORDER BY order_ym;


SELECT category,
       ROUND(SUM(revenue), 0)                                     AS revenue,
       ROUND(SUM(profit), 0)                                      AS profit,
       ROUND(100.0 * SUM(profit) / SUM(revenue), 1)               AS margin_pct,
       SUM(quantity)                                              AS units_sold,
       ROUND(100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER (), 1) AS revenue_share_pct
FROM vw_sales
GROUP BY category
ORDER BY revenue DESC;

-- q04: top 10 products by revenue (RANK)
SELECT product_name, category,
       ROUND(SUM(revenue), 0) AS revenue,
       ROUND(SUM(profit), 0)  AS profit,
       RANK() OVER (ORDER BY SUM(revenue) DESC) AS revenue_rank
FROM vw_sales
GROUP BY product_name, category
ORDER BY revenue_rank
LIMIT 10;

-- q05: revenue by region and city
SELECT region, city, ROUND(SUM(revenue), 0) AS revenue, COUNT(DISTINCT order_id) AS orders
FROM vw_sales
GROUP BY region, city
ORDER BY revenue DESC;

-- q06: top 10 customers
SELECT customer_id, customer_name, city, COUNT(DISTINCT order_id) AS orders, ROUND(SUM(revenue), 0) AS revenue
FROM vw_sales
GROUP BY customer_id, customer_name, city
ORDER BY revenue DESC
LIMIT 10;

-- q07: customers who never placed an order (LEFT JOIN + IS NULL)
SELECT c.customer_id, c.customer_name, c.city, c.signup_date
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.signup_date;

-- q08: payment method share (window function over an aggregate)
SELECT payment_method,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(revenue), 0)   AS revenue,
       ROUND(100.0 * COUNT(DISTINCT order_id) / SUM(COUNT(DISTINCT order_id)) OVER (), 1) AS order_share_pct
FROM vw_sales
GROUP BY payment_method
ORDER BY orders DESC;



-- q09: RFM score and segment for every customer
SELECT * FROM vw_rfm ORDER BY monetary DESC;




-- q10: best category in each region (RANK with PARTITION BY)
SELECT region, category, ROUND(SUM(revenue), 0) AS revenue,
       RANK() OVER (PARTITION BY region ORDER BY SUM(revenue) DESC) AS rank_in_region
FROM vw_sales
GROUP BY region, category
ORDER BY region, rank_in_region;

