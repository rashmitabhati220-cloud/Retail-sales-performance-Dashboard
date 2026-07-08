-- 05_monthly_orders.sql
-- Distinct order (invoice) volume by month -> the Monthly Order Volume chart.

SELECT
    strftime('%Y-%m', InvoiceDate)           AS month,
    COUNT(DISTINCT Invoice)                  AS orders
FROM online_retail
WHERE Invoice NOT LIKE 'C%'
  AND Quantity > 0
  AND Price > 0
GROUP BY month
ORDER BY month;
