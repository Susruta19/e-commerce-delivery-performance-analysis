SELECT
  COUNT(*) FILTER (WHERE order_purchase_timestamp > order_delivered_customer_date) AS before_purchase,
  COUNT(*) FILTER (WHERE order_delivered_customer_date < order_delivered_carrier_date) AS before_carrier
FROM orders
WHERE order_status = 'delivered';
