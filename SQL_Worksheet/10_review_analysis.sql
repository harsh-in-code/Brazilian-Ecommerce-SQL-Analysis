
-- =====================================================
-- FILE: 10_review_analysis.sql
-- PURPOSE: Customer satisfaction analysis
-- =====================================================

-- 1. Average review score

SELECT
    ROUND(AVG(REVIEW_SCORE), 2) AS AVG_REVIEW_SCORE
FROM OLIST_REVIEWS_RAW;

-- 2. Total customer reviews

SELECT COUNT(*) AS TOTAL_REVIEWS
FROM OLIST_REVIEWS_RAW;

-- 3. Low-rated reviews (1 or 2 stars)

SELECT COUNT(*) AS LOW_RATED_REVIEWS
FROM OLIST_REVIEWS_RAW
WHERE REVIEW_SCORE IN (1, 2);

-- 4. Low-rated review percentage

SELECT
    ROUND(
        100.0 * SUM(
            CASE WHEN REVIEW_SCORE IN (1, 2)
                 THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS LOW_RATING_PERCENTAGE
FROM OLIST_REVIEWS_RAW;

-- 5. Review score distribution

SELECT
    REVIEW_SCORE,
    COUNT(*) AS TOTAL_REVIEWS
FROM OLIST_REVIEWS_RAW
GROUP BY REVIEW_SCORE
ORDER BY REVIEW_SCORE;

-- 6. Average review score by product category

SELECT
    I.PRODUCT_CATEGORY_NAME,
    ROUND(AVG(R.REVIEW_SCORE), 2) AS AVG_REVIEW_SCORE
FROM OLIST_REVIEWS_RAW R
JOIN ORDER_ITEMS_ANALYTICS I
    ON R.ORDER_ID = I.ORDER_ID
GROUP BY I.PRODUCT_CATEGORY_NAME
ORDER BY AVG_REVIEW_SCORE;
