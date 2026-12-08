USE ecommerce_project;

-- Query 1: Overall Business KPIs
SELECT 
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS profit_margin_pct,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore;

-- Query 2: Performance by Category & Sub-Category
SELECT 
    Category,
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Category, `Sub-Category`
ORDER BY total_profit DESC;

-- Query 3: Money-Losing Sub-Categories
SELECT 
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_loss
FROM superstore
GROUP BY `Sub-Category`
HAVING total_loss < 0
ORDER BY total_loss ASC;

-- Query 4: Shipping Mode & Discount Impact
SELECT 
    `Ship Mode`,
    COUNT(DISTINCT `Order ID`) AS order_count,
    ROUND(AVG(Discount) * 100, 2) AS avg_discount_pct,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY `Ship Mode`
ORDER BY order_count DESC;

