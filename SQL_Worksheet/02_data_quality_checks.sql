
-- =====================================================
-- FILE: 02_data_quality_checks.sql
-- PURPOSE: Check missing values and duplicate records
-- =====================================================

-- 1. Total number of records
SELECT COUNT(*) AS TOTAL_RECORDS
FROM OLIST_ORDERS_RAW;

-- 2. Check duplicate order IDs
SELECT
    ORDER_ID,
    COUNT(*) AS DUPLICATE_COUNT
FROM OLIST_ORDERS_RAW
GROUP BY ORDER_ID
HAVING COUNT(*) > 1;

-- 3. Check missing order IDs
SELECT COUNT(*) AS MISSING_ORDER_IDS
FROM OLIST_ORDERS_RAW
WHERE ORDER_ID IS NULL;

-- 4. Check missing customer IDs
SELECT COUNT(*) AS MISSING_CUSTOMER_IDS
FROM OLIST_ORDERS_RAW
WHERE CUSTOMER_ID IS NULL;

-- 5. Check order status distribution
SELECT
    ORDER_STATUS,
    COUNT(*) AS TOTAL_ORDERS
FROM OLIST_ORDERS_RAW
GROUP BY ORDER_STATUS
ORDER BY TOTAL_ORDERS DESC;

-- 6. Check order date range
SELECT
    MIN(ORDER_PURCHASE_TIMESTAMP) AS FIRST_ORDER,
    MAX(ORDER_PURCHASE_TIMESTAMP) AS LAST_ORDER
FROM OLIST_ORDERS_RAW;
