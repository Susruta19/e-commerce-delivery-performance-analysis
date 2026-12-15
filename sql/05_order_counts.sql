-- 01_order_counts.sql
-- Purpose: confirm the "delivered orders" base list before any analysis.
-- Definition: delivered = order_status 'delivered' AND order_delivered_customer_date IS NOT NULL

-- 1. Total orders, and is order_id unique?
SELECT COUNT(*) AS total_orders,
       COUNT(DISTINCT order_id) AS total_distinct_orders
FROM orders;
-- Result: 99441 and 99441 -> order_id is unique (one row per order)

-- 2. Orders matching the delivered definition
SELECT COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;
-- Result: 96470

-- 3. Status 'delivered' but no customer delivery date
SELECT COUNT(*) AS delivered_missing_customer_date
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NULL;
-- Result: 8 (excluded: without a delivery date we cannot tell if they were late)

-- 4. Reconciliation: all orders with status 'delivered'
SELECT COUNT(*) AS all_delivered_status
FROM orders
WHERE order_status = 'delivered';
-- Result: 96478 (= 96470 + 8, nothing unaccounted for)
