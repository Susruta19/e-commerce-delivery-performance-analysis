CREATE OR REPLACE VIEW state_late_metrics AS
WITH state_stats AS (
    SELECT
        c.customer_state,
        COUNT(*) AS delivered_orders,
        COUNT(*) FILTER (
            WHERE o.order_delivered_customer_date::date
                > o.order_estimated_delivery_date::date
        ) AS late_deliveries
    FROM orders o
    JOIN customers c
        ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
    GROUP BY c.customer_state
)
SELECT
    customer_state,
    delivered_orders,
    late_deliveries,
    ROUND(100.0 * late_deliveries / NULLIF(delivered_orders, 0), 2) AS late_percentage
FROM state_stats
ORDER BY late_percentage DESC;
