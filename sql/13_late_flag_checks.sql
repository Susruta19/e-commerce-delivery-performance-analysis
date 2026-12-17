-- Late = customer delivery date later than estimated delivery date (dates only)

-- 1. is_late vs a date-only recheck. Expected: 0 rows
SELECT d.order_id, d.is_late
FROM delivered_orders d
JOIN orders o ON o.order_id = d.order_id
WHERE d.is_late IS DISTINCT FROM
      (o.order_delivered_customer_date::date > o.order_estimated_delivery_date::date);

