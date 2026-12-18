SELECT
    customer_state,
    delivered_orders,
    late_deliveries,
    late_percentage,
    ROUND(100.0 * late_deliveries / SUM(late_deliveries) OVER (), 2) AS pct_of_all_late
FROM state_late_metrics
WHERE delivered_orders >= 100
ORDER BY late_deliveries DESC
LIMIT 5;
