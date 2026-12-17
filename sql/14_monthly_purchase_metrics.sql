CREATE OR REPLACE VIEW monthly_purchase_metrics AS
WITH monthly_stats AS (
    SELECT
        EXTRACT(YEAR FROM order_purchase_timestamp) AS purchase_year,
        EXTRACT(MONTH FROM order_purchase_timestamp) AS purchase_month,
        COUNT(*) AS delivered_orders,
        COUNT(*) FILTER (
            WHERE order_delivered_customer_date::date
                > order_estimated_delivery_date::date
        ) AS late_deliveries
    FROM orders
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
      AND order_estimated_delivery_date IS NOT NULL
    GROUP BY 1, 2
),
monthly_pct AS (
    SELECT *, 100.0 * late_deliveries / delivered_orders AS late_pct
    FROM monthly_stats
)
SELECT
    purchase_year,
    purchase_month,
    delivered_orders,
    late_deliveries,
    ROUND(late_pct, 2) AS late_percentage,
    ROUND(late_pct - LAG(late_pct) OVER (ORDER BY purchase_year, purchase_month), 2)
        AS mom_change_pct_points
FROM monthly_pct
ORDER BY purchase_year, purchase_month;

-- Reconciliation: expected 96470 and 6534
SELECT SUM(delivered_orders), SUM(late_deliveries) FROM monthly_purchase_metrics;

-- Worst months
SELECT * FROM monthly_purchase_metrics
WHERE delivered_orders >= 100
ORDER BY late_percentage DESC
LIMIT 3;
