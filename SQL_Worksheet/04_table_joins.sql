
-- =====================================================
-- FILE: 04_table_joins.sql
-- PURPOSE: Combine orders, customers and order items
-- =====================================================

-- 1. Orders with customer information

SELECT
    O.ORDER_ID,
    O.CUSTOMER_ID,
    O.ORDER_STATUS,
    O.ORDER_PURCHASE_TIMESTAMP,
    C.CUSTOMER_CITY,
    C.CUSTOMER_STATE
FROM ORDERS_CLEAN O
LEFT JOIN OLIST_CUSTOMERS_RAW C
    ON O.CUSTOMER_ID = C.CUSTOMER_ID;

-- 2. Orders with product and seller information

SELECT
    I.ORDER_ID,
    I.PRODUCT_ID,
    I.SELLER_ID,
    I.PRICE,
    I.FREIGHT_VALUE,
    P.PRODUCT_CATEGORY_NAME,
    S.SELLER_CITY,
    S.SELLER_STATE
FROM OLIST_ORDER_ITEMS_RAW I
LEFT JOIN OLIST_PRODUCTS_RAW P
    ON I.PRODUCT_ID = P.PRODUCT_ID
LEFT JOIN OLIST_SELLERS_RAW S
    ON I.SELLER_ID = S.SELLER_ID;

-- 3. Orders with customer reviews

SELECT
    O.ORDER_ID,
    O.ORDER_STATUS,
    R.REVIEW_SCORE
FROM ORDERS_CLEAN O
LEFT JOIN OLIST_REVIEWS_RAW R
    ON O.ORDER_ID = R.ORDER_ID;
