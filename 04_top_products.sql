-- 04_top_products.sql
-- Top 10 products by revenue (Regency Cakestand leads).

SELECT
    StockCode,
    MAX(Description)                          AS description,
    ROUND(SUM(Quantity * Price), 2)          AS revenue,
    SUM(Quantity)                            AS units_sold
FROM online_retail
WHERE Invoice NOT LIKE 'C%'
  AND Quantity > 0
  AND Price > 0
GROUP BY StockCode
ORDER BY revenue DESC
LIMIT 10;
