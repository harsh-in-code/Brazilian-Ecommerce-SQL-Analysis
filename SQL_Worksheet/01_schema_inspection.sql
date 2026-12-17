
-- =====================================================
-- PROJECT: Brazilian E-Commerce Sales Analysis
-- DATABASE: Oracle SQL Developer
-- FILE: 01_schema_inspection.sql
-- PURPOSE: Inspect imported database tables and columns
-- =====================================================

-- 1. Check database connection
SELECT SYSDATE AS CURRENT_DATE
FROM DUAL;

-- 2. Display all available tables
SELECT TABLE_NAME
FROM USER_TABLES
ORDER BY TABLE_NAME;

-- 3. Check the structure of the orders table
DESC OLIST_ORDERS_RAW;

-- 4. Count total orders
SELECT COUNT(*) AS TOTAL_ORDERS
FROM OLIST_ORDERS_RAW;

-- 5. Preview the first 10 records
SELECT *
FROM OLIST_ORDERS_RAW
FETCH FIRST 10 ROWS ONLY;

-- 6. Check all columns and their data types
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    DATA_LENGTH,
    NULLABLE
FROM USER_TAB_COLUMNS
WHERE TABLE_NAME = 'OLIST_ORDERS_RAW'
ORDER BY COLUMN_ID;
