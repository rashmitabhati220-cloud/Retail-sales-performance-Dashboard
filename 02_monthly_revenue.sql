-- 02_monthly_revenue.sql
-- Revenue by calendar month -> the seasonal trend (watch the November peak).

SELECT
    strftime('%Y-%m', InvoiceDate)           AS month,
    ROUND(SUM(Quantity * Price), 2)          AS revenue
FROM online_retail
WHERE Invoice NOT LIKE 'C%'
  AND Quantity > 0
  AND Price > 0
GROUP BY month
ORDER BY month;
