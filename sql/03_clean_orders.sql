-- 03_clean_orders.sql
-- Date: 2026-12-14
-- Purpose: fix orders where customer delivery date exists but courier date is missing
-- BEFORE running: count affected rows and write the number in LOG.md

-- SELECT COUNT(*) FROM orders WHERE <customer date> IS NOT NULL AND <courier date> IS NULL;

-- UPDATE orders SET ... WHERE ...;

-- AFTER running: re-run the count (should be 0, or explain why not)
