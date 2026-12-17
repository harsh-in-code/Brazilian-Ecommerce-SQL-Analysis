
-- =====================================================
-- FILE: 09_delivery_analysis.sql
-- PURPOSE: Delivery and logistics analysis
-- =====================================================

-- 1. Average delivery time in days

SELECT
    ROUND(
        AVG(
            ORDER_DELIVERED_CUSTOMER_DATE
            - ORDER_PURCHASE_TIMESTAMP
        ), 2
    ) AS AVG_DELIVERY_DAYS
FROM ORDERS_ANALYTICS
WHERE ORDER_DELIVERED_CUSTOMER_DATE IS NOT NULL;

-- 2. Orders delivered after estimated date

SELECT
    COUNT(*) AS LATE_DELIVERIES
FROM ORDERS_ANALYTICS
WHERE ORDER_DELIVERED_CUSTOMER_DATE
      > ORDER_ESTIMATED_DELIVERY_DATE;

-- 3. Delivery status overview

SELECT
    ORDER_STATUS,
    COUNT(*) AS TOTAL_ORDERS
FROM ORDERS_ANALYTICS
GROUP BY ORDER_STATUS
ORDER BY TOTAL_ORDERS DESC;

-- 4. Average delivery days by customer state

SELECT
    CUSTOMER_STATE,
    ROUND(
        AVG(
            ORDER_DELIVERED_CUSTOMER_DATE
            - ORDER_PURCHASE_TIMESTAMP
        ), 2
    ) AS AVG_DELIVERY_DAYS
FROM ORDERS_ANALYTICS
WHERE ORDER_DELIVERED_CUSTOMER_DATE IS NOT NULL
GROUP BY CUSTOMER_STATE
ORDER BY AVG_DELIVERY_DAYS DESC;
