USE EcommercePortfolio;
GO

-- 01 检查行数
SELECT COUNT(*) AS customers_count FROM customers;
SELECT COUNT(*) AS products_count FROM products;
SELECT COUNT(*) AS orders_count FROM orders;
SELECT COUNT(*) AS order_items_count FROM order_items;
SELECT COUNT(*) AS returns_count FROM returns;
SELECT COUNT(*) AS marketing_spend_count FROM marketing_spend;

-- 02 查看每张表前 5 行
SELECT TOP 5 * FROM customers;
SELECT TOP 5 * FROM products;
SELECT TOP 5 * FROM orders;
SELECT TOP 5 * FROM order_items;
SELECT TOP 5 * FROM returns;
SELECT TOP 5 * FROM marketing_spend;

-- 03 第一个 JOIN 查询：订单明细 + 订单 + 产品
SELECT TOP 20
    oi.order_item_id,
    o.order_id,
    o.order_date,
    o.channel,
    o.order_status,
    p.product_name,
    p.category,
    oi.quantity,
    oi.line_revenue,
    oi.line_cost,
    oi.line_profit
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
LEFT JOIN products p
    ON oi.product_id = p.product_id;

-- 04 核心 KPI 查询
SELECT
    SUM(oi.line_revenue) AS total_revenue,
    SUM(oi.line_cost) AS total_cost,
    SUM(oi.line_profit) AS total_profit,
    SUM(oi.line_profit) * 1.0 / NULLIF(SUM(oi.line_revenue), 0) AS profit_margin,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS total_customers,
    SUM(oi.line_revenue) * 1.0 / NULLIF(COUNT(DISTINCT o.order_id), 0) AS average_order_value
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed';

-- 05 品类收入分析
SELECT
    p.category,
    ROUND(SUM(oi.line_revenue), 2) AS total_revenue,
    ROUND(SUM(oi.line_profit), 2) AS total_profit,
    ROUND(SUM(oi.line_profit) * 1.0 / NULLIF(SUM(oi.line_revenue), 0), 4) AS profit_margin,
    COUNT(DISTINCT o.order_id) AS orders,
    SUM(oi.quantity) AS units_sold
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'Completed'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 06 渠道收入分析
SELECT
    o.channel,
    ROUND(SUM(oi.line_revenue), 2) AS total_revenue,
    ROUND(SUM(oi.line_profit), 2) AS total_profit,
    ROUND(SUM(oi.line_profit) * 1.0 / NULLIF(SUM(oi.line_revenue), 0), 4) AS profit_margin,
    COUNT(DISTINCT o.order_id) AS orders
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY o.channel
ORDER BY total_revenue DESC;

-- 07 渠道 ROAS 分析
WITH monthly_channel_sales AS (
    SELECT
        FORMAT(o.order_date, 'yyyy-MM') AS month,
        o.channel,
        SUM(oi.line_revenue) AS revenue
    FROM order_items oi
    LEFT JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY FORMAT(o.order_date, 'yyyy-MM'), o.channel
),
channel_sales AS (
    SELECT
        channel,
        SUM(revenue) AS total_revenue
    FROM monthly_channel_sales
    GROUP BY channel
),
channel_spend AS (
    SELECT
        channel,
        SUM(spend) AS total_spend,
        SUM(clicks) AS total_clicks,
        SUM(impressions) AS total_impressions
    FROM marketing_spend
    GROUP BY channel
)
SELECT
    cs.channel,
    ROUND(cs.total_revenue, 2) AS total_revenue,
    ROUND(csp.total_spend, 2) AS total_spend,
    ROUND(cs.total_revenue * 1.0 / NULLIF(csp.total_spend, 0), 2) AS roas,
    csp.total_clicks,
    csp.total_impressions
FROM channel_sales cs
LEFT JOIN channel_spend csp
    ON cs.channel = csp.channel
ORDER BY roas DESC;

-- 08 月度趋势 + 环比增长
WITH monthly_sales AS (
    SELECT
        FORMAT(o.order_date, 'yyyy-MM') AS order_month,
        SUM(oi.line_revenue) AS total_revenue,
        SUM(oi.line_profit) AS total_profit,
        COUNT(DISTINCT o.order_id) AS orders
    FROM order_items oi
    LEFT JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY FORMAT(o.order_date, 'yyyy-MM')
)
SELECT
    order_month,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(total_profit, 2) AS total_profit,
    orders,
    ROUND(LAG(total_revenue) OVER (ORDER BY order_month), 2) AS previous_month_revenue,
    ROUND(total_revenue - LAG(total_revenue) OVER (ORDER BY order_month), 2) AS revenue_change,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (ORDER BY order_month)) * 1.0
        / NULLIF(LAG(total_revenue) OVER (ORDER BY order_month), 0),
        4
    ) AS mom_growth_rate
FROM monthly_sales
ORDER BY order_month;

-- 09 客户分层分析
SELECT
    c.segment,
    ROUND(SUM(oi.line_revenue), 2) AS total_revenue,
    ROUND(SUM(oi.line_profit), 2) AS total_profit,
    ROUND(SUM(oi.line_profit) * 1.0 / NULLIF(SUM(oi.line_revenue), 0), 4) AS profit_margin,
    COUNT(DISTINCT o.order_id) AS orders,
    COUNT(DISTINCT c.customer_id) AS customers,
    ROUND(SUM(oi.line_revenue) * 1.0 / NULLIF(COUNT(DISTINCT o.order_id), 0), 2) AS average_order_value,
    ROUND(SUM(oi.line_revenue) * 1.0 / NULLIF(COUNT(DISTINCT c.customer_id), 0), 2) AS revenue_per_customer
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'Completed'
GROUP BY c.segment
ORDER BY total_revenue DESC;

-- 10 品类退货率分析
SELECT
    p.category,
    COUNT(DISTINCT oi.order_item_id) AS sold_items,
    COUNT(DISTINCT r.return_id) AS returned_items,
    ROUND(COUNT(DISTINCT r.return_id) * 1.0 / NULLIF(COUNT(DISTINCT oi.order_item_id), 0), 4) AS return_rate,
    ROUND(SUM(r.refund_amount), 2) AS refund_amount
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
LEFT JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN returns r
    ON oi.order_item_id = r.order_item_id
WHERE o.order_status = 'Completed'
GROUP BY p.category
ORDER BY return_rate DESC;

-- 11 折扣影响分析
SELECT
    oi.discount_rate,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(SUM(oi.line_revenue), 2) AS total_revenue,
    ROUND(AVG(oi.line_revenue), 2) AS avg_line_revenue,
    ROUND(SUM(oi.line_profit), 2) AS total_profit,
    ROUND(SUM(oi.line_profit) * 1.0 / NULLIF(SUM(oi.line_revenue), 0), 4) AS profit_margin
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY oi.discount_rate
ORDER BY oi.discount_rate;

-- 11 折扣影响分析：修正版，把 time 类型转成折扣百分比
WITH clean_items AS (
    SELECT
        oi.*,
        DATEPART(MINUTE, oi.discount_rate) / 100.0 AS discount_rate_decimal
    FROM order_items oi
)
SELECT
    CONCAT(CAST(discount_rate_decimal * 100 AS INT), '%') AS discount_rate,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(SUM(ci.line_revenue), 2) AS total_revenue,
    ROUND(AVG(ci.line_revenue), 2) AS avg_line_revenue,
    ROUND(SUM(ci.line_profit), 2) AS total_profit,
    ROUND(SUM(ci.line_profit) * 1.0 / NULLIF(SUM(ci.line_revenue), 0), 4) AS profit_margin
FROM clean_items ci
LEFT JOIN orders o
    ON ci.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY discount_rate_decimal
ORDER BY discount_rate_decimal;

-- 12 每个品类内产品收入排名
WITH product_sales AS (
    SELECT
        p.category,
        p.product_name,
        ROUND(SUM(oi.line_revenue), 2) AS total_revenue,
        ROUND(SUM(oi.line_profit), 2) AS total_profit
    FROM order_items oi
    LEFT JOIN orders o
        ON oi.order_id = o.order_id
    LEFT JOIN products p
        ON oi.product_id = p.product_id
    WHERE o.order_status = 'Completed'
    GROUP BY p.category, p.product_name
)
SELECT
    category,
    product_name,
    total_revenue,
    total_profit,
    RANK() OVER (
        PARTITION BY category
        ORDER BY total_revenue DESC
    ) AS category_rank
FROM product_sales
ORDER BY category, category_rank;

-- 13 客户 LTV / 客户价值排行
SELECT TOP 20
    c.customer_id,
    c.customer_name,
    c.segment,
    c.city,
    MIN(o.order_date) AS first_order_date,
    MAX(o.order_date) AS last_order_date,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(SUM(oi.line_revenue), 2) AS lifetime_revenue,
    ROUND(SUM(oi.line_profit), 2) AS lifetime_profit
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_id, c.customer_name, c.segment, c.city
ORDER BY lifetime_revenue DESC;

-- 14 复购分析
WITH customer_orders AS (
    SELECT
        c.customer_id,
        c.segment,
        COUNT(DISTINCT o.order_id) AS completed_orders,
        SUM(oi.line_revenue) AS lifetime_revenue
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    LEFT JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.customer_id, c.segment
)
SELECT
    segment,
    COUNT(*) AS customers,
    SUM(CASE WHEN completed_orders >= 2 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(SUM(CASE WHEN completed_orders >= 2 THEN 1 ELSE 0 END) * 1.0 / NULLIF(COUNT(*), 0), 4) AS repeat_customer_rate,
    ROUND(AVG(completed_orders * 1.0), 2) AS avg_completed_orders,
    ROUND(AVG(lifetime_revenue), 2) AS avg_lifetime_revenue
FROM customer_orders
GROUP BY segment
ORDER BY repeat_customer_rate DESC;



