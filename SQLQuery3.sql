USE OlistAnalyticsDB;
GO

-- 1. Delivery SLA vs Average Delay Days
SELECT
    sla_status,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(delivery_delay_days), 2) AS avg_delay_days
FROM stg.orders
WHERE sla_status IN ('On-Time', 'Late (SLA Breach)')
GROUP BY sla_status;

-- 2. Monthly Revenue (Payments) & Month-over-Month (MoM) Growth
WITH monthly_rev AS (
    SELECT
        o.order_year_month,
        ROUND(SUM(p.payment_value), 2) AS monthly_payment_brl
    FROM stg.orders o
    JOIN stg.payments p ON o.order_id = p.order_id
    WHERE o.order_year_month IS NOT NULL
    GROUP BY o.order_year_month
)
SELECT
    order_year_month,
    monthly_payment_brl,
    LAG(monthly_payment_brl) OVER (ORDER BY order_year_month) AS prev_month_brl,
    ROUND(
        ((monthly_payment_brl - LAG(monthly_payment_brl) OVER (ORDER BY order_year_month))
         / NULLIF(LAG(monthly_payment_brl) OVER (ORDER BY order_year_month), 0)) * 100,
        2
    ) AS mom_growth_pct
FROM monthly_rev
ORDER BY order_year_month;

-- 3. Top 10 Categories by Revenue & Freight Share %
SELECT TOP 10
    p.category_clean,
    ROUND(SUM(i.price), 2) AS total_item_price,
    ROUND(SUM(i.freight_value), 2) AS total_freight_value,
    ROUND(
        (SUM(i.freight_value) / NULLIF(SUM(i.total_item_value), 0)) * 100,
        2
    ) AS freight_share_pct,
    DENSE_RANK() OVER (ORDER BY SUM(i.price) DESC) AS revenue_rank
FROM stg.order_items i
JOIN stg.products p ON i.product_id = p.product_id
GROUP BY p.category_clean
ORDER BY total_item_price DESC;