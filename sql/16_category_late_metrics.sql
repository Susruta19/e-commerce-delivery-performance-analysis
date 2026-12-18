-- An order with several categories counts once in each
CREATE OR REPLACE VIEW category_late_metrics AS
WITH category_stats AS (
    SELECT
        COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category_english,
        COUNT(DISTINCT o.order_id) AS delivered_orders,
        COUNT(DISTINCT o.order_id) FILTER (
            WHERE o.order_delivered_customer_date::date
                > o.order_estimated_delivery_date::date
        ) AS late_deliveries
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    LEFT JOIN product_category_name_translation t
        ON p.product_category_name = t.product_category_name
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
    GROUP BY 1
)
SELECT
    category_english,
    delivered_orders,
    late_deliveries,
    ROUND(100.0 * late_deliveries / NULLIF(delivered_orders, 0), 2) AS late_percentage
FROM category_stats
ORDER BY late_percentage DESC;
