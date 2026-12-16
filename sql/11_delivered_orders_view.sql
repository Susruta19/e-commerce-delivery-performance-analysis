DROP VIEW IF EXISTS delivered_orders;

CREATE VIEW delivered_orders AS
SELECT order_id,
       customer_id,
       order_purchase_timestamp,
       order_delivered_customer_date::date - order_estimated_delivery_date::date AS days_late,
       order_delivered_customer_date::date > order_estimated_delivery_date::date AS is_late
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_delivered_carrier_date IS NOT NULL;

SELECT is_late, COUNT(*), MIN(days_late), MAX(days_late) FROM delivered_orders GROUP BY is_late;
