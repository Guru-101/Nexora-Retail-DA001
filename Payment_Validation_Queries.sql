-- DA-001: Payment-to-order validation
-- Review actual schema and identifiers before running.
-- These are independent SQL validation equivalents, not a claim that SQL was already executed.

-- 1. Compare total orders, distinct orders with payment records, and payment rows.
SELECT
    (SELECT COUNT(DISTINCT order_id) FROM Orders) AS distinct_orders,
    (SELECT COUNT(DISTINCT order_id) FROM Payments) AS orders_with_payment,
    (SELECT COUNT(*) FROM Payments) AS payment_records;

-- 2. Find orders with more than one payment record.
SELECT
    order_id,
    COUNT(*) AS payment_record_count
FROM Payments
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 3. Find orders with no corresponding payment record.
SELECT o.order_id
FROM Orders AS o
LEFT JOIN Payments AS p
    ON p.order_id = o.order_id
WHERE p.order_id IS NULL;

-- 4. Inspect payment status counts and shares.
SELECT
    payment_status,
    COUNT(*) AS payment_records,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM Payments
GROUP BY payment_status
ORDER BY payment_records DESC;
