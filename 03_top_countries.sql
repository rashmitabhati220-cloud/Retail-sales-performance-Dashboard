-- 03_top_countries.sql
-- Top 10 countries by revenue. The UK dominates (~85%); the rest is the
-- international-expansion opportunity.

SELECT
    Country,
    ROUND(SUM(Quantity * Price), 2)                                   AS revenue,
    ROUND(100.0 * SUM(Quantity * Price) /
          (SELECT SUM(Quantity * Price) FROM online_retail
           WHERE Invoice NOT LIKE 'C%' AND Quantity > 0 AND Price > 0), 1) AS pct_of_total
FROM online_retail
WHERE Invoice NOT LIKE 'C%'
  AND Quantity > 0
  AND Price > 0
GROUP BY Country
ORDER BY revenue DESC
LIMIT 10;
