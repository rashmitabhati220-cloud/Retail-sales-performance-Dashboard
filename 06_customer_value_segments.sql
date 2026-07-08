-- 06_customer_value_segments.sql
-- Customer lifetime spend, bucketed into value tiers.
-- This is the SQL equivalent of the Level-of-Detail (LOD) segmentation on the dashboard.
-- Customers with no Customer ID are excluded (can't attribute spend to a person).

WITH customer_spend AS (
    SELECT
        "Customer ID"                         AS customer_id,
        SUM(Quantity * Price)                 AS lifetime_spend
    FROM online_retail
    WHERE Invoice NOT LIKE 'C%'
      AND Quantity > 0
      AND Price > 0
      AND "Customer ID" IS NOT NULL
    GROUP BY "Customer ID"
),
segmented AS (
    SELECT
        customer_id,
        lifetime_spend,
        CASE
            WHEN lifetime_spend >= 5000 THEN '1. VIP (5K+)'
            WHEN lifetime_spend >= 1000 THEN '2. High Value (1K-5K)'
            WHEN lifetime_spend >= 250  THEN '3. Mid Value (250-1K)'
            ELSE                             '4. Low Value (<250)'
        END                                   AS segment
    FROM customer_spend
)
SELECT
    segment,
    COUNT(*)                                  AS customers,
    ROUND(SUM(lifetime_spend), 2)             AS segment_revenue,
    ROUND(AVG(lifetime_spend), 2)             AS avg_spend
FROM segmented
GROUP BY segment
ORDER BY segment;
