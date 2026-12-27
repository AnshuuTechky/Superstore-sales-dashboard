-- 1. Category performance (JOIN)
SELECT p.category,
       ROUND(SUM(o.sales), 0) AS total_sales,
       ROUND(SUM(o.profit), 0) AS total_profit,
       ROUND(100.0 * SUM(o.profit) / SUM(o.sales), 1) AS margin_pct
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_profit DESC;

-- 2. Year-over-year growth (CTE + LAG)
WITH yearly AS (
    SELECT strftime('%Y', order_date) AS year, SUM(sales) AS sales
    FROM orders
    GROUP BY year
)
SELECT year,
       ROUND(sales, 0) AS sales,
       ROUND(100.0 * (sales - LAG(sales) OVER (ORDER BY year))
             / LAG(sales) OVER (ORDER BY year), 1) AS yoy_pct
FROM yearly;

-- 3. Top 3 customers per region (CTE + RANK)
WITH totals AS (
    SELECT o.region, c.customer_name, SUM(o.sales) AS sales
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    GROUP BY o.region, c.customer_id, c.customer_name
),
ranked AS (
    SELECT *, RANK() OVER (PARTITION BY region ORDER BY sales DESC) AS rnk
    FROM totals
)
SELECT region, rnk, customer_name, ROUND(sales, 0) AS sales
FROM ranked
WHERE rnk <= 3
ORDER BY region, rnk;

-- 4. Top 10 products by sales
SELECT p.product_name,
       ROUND(SUM(o.sales), 0) AS sales,
       ROUND(SUM(o.profit), 0) AS profit
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY SUM(o.sales) DESC
LIMIT 10;

-- 5. Region performance and discount
SELECT region,
       ROUND(SUM(sales), 0) AS sales,
       ROUND(SUM(profit), 0) AS profit,
       ROUND(100.0 * SUM(profit) / SUM(sales), 1) AS margin_pct,
       ROUND(100.0 * AVG(discount), 1) AS avg_discount_pct
FROM orders
GROUP BY region
ORDER BY margin_pct;