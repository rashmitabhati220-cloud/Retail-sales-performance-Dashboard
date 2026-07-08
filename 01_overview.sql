-- 01_overview.sql
-- Headline totals for the dashboard KPIs.
-- Assumes a table `online_retail` with columns:
--   Invoice, StockCode, Description, Quantity, InvoiceDate, Price, "Customer ID", Country
-- Revenue is Quantity * Price. We exclude cancellations (Invoice starting with 'C')
-- and non-positive quantities/prices so totals match "real" sales.

SELECT
    ROUND(SUM(Quantity * Price), 2)          AS total_revenue,
    COUNT(DISTINCT Invoice)                  AS total_orders,
    COUNT(DISTINCT "Customer ID")            AS total_customers,
    MIN(InvoiceDate)                         AS first_order,
    MAX(InvoiceDate)                         AS last_order
FROM online_retail
WHERE Invoice NOT LIKE 'C%'      -- drop cancellations
  AND Quantity > 0
  AND Price > 0;
