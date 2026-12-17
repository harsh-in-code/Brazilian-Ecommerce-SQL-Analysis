
-- =====================================================
-- FILE: 03_data_cleaning.sql
-- PURPOSE: Create a cleaned orders view
-- =====================================================

-- Remove leading/trailing spaces and standardize text.
-- Keep the original raw table unchanged.

CREATE OR REPLACE VIEW ORDERS_CLEAN AS
SELECT
    TRIM(ORDER_ID) AS ORDER_ID,
    TRIM(CUSTOMER_ID) AS CUSTOMER_ID,
    LOWER(TRIM(ORDER_STATUS)) AS ORDER_STATUS,
    ORDER_PURCHASE_TIMESTAMP,
    ORDER_APPROVED_AT,
    ORDER_DELIVERED_CARRIER_DATE,
    ORDER_DELIVERED_CUSTOMER_DATE,
    ORDER_ESTIMATED_DELIVERY_DATE
FROM OLIST_ORDERS_RAW
WHERE ORDER_ID IS NOT NULL
  AND CUSTOMER_ID IS NOT NULL;

-- Verify the cleaned view
SELECT COUNT(*) AS CLEANED_RECORDS
FROM ORDERS_CLEAN;

-- Check for duplicate order IDs
SELECT ORDER_ID, COUNT(*)
FROM ORDERS_CLEAN
GROUP BY ORDER_ID
HAVING COUNT(*) > 1;

-- Check for missing order status
SELECT COUNT(*) AS MISSING_STATUS
FROM ORDERS_CLEAN
WHERE ORDER_STATUS IS NULL;
