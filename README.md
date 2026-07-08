# Retail Sales Performance Dashboard

Analysis of **1M+ transactions** from a UK-based online retailer (the public *Online Retail II* dataset, Dec 2009 – Dec 2011) to find where revenue comes from, how seasonal it is, and which customers matter most.

## Business Question

For a UK online retailer doing ~£19M in sales, **where are the growth levers?** Specifically:

1. How does revenue trend over time, and how seasonal is it?
2. Which countries and products drive the most revenue?
3. Who are the highest-value customers, and how concentrated is revenue among them?

## Dataset

- **Source:** Online Retail II (UCI Machine Learning Repository / Kaggle)
- **Size:** ~1,000,000+ transaction rows
- **Grain:** one row per line item on an invoice
- **Period:** December 2009 – December 2011
- **Key fields:** `Invoice`, `StockCode`, `Description`, `Quantity`, `InvoiceDate`, `Price`, `Customer ID`, `Country`
- **Revenue** is derived as `Quantity * Price`.

## Tools Used

- **Google Sheets / Excel** — initial cleaning and sanity checks
- **SQL / SQLite (DB Browser)** — aggregation and the customer-segmentation logic
- **Python (pandas, matplotlib)** — churn & customer-lifetime-value (CLV) analysis (`retail_churn_clv.ipynb`)
- **Tableau Public** — dashboard and visualisation

## Key Findings

1. **~£19.3M in revenue across 45,330 orders** over the two-year window.
2. **Revenue is highly seasonal** — a pronounced November peak (~2.5x the baseline monthly run-rate) driven by pre-holiday demand.
3. **The UK dominates: ~85% of revenue (~£16.4M).** The next markets — EIRE, Netherlands, Germany — are the largest international ones but look **under-penetrated** relative to their size.
4. **Revenue is product-concentrated at the top** — the top 10 SKUs (led by the *Regency Cakestand 3 Tier*) account for an outsized share of sales.
5. **Customer value is heavily skewed (a Pareto story).** Of **5,942 customers**, only **641 (~11%) are "VIP" (£5K+ lifetime spend)** yet they drive a disproportionate share of revenue — a clear retention priority.

| Segment | Lifetime spend | Customers |
| :-- | :-- | --: |
| VIP | £5,000+ | 641 |
| High value | £1,000–5,000 | 2,050 |
| Mid value | £250–1,000 | 2,102 |
| Low value | < £250 | 1,149 |

**So what:** double down on **retaining the ~641 VIP customers**, lean into the **November seasonal peak**, and treat **EIRE / Netherlands / Germany** as the first international-growth test markets.

## Dashboard

[View the live dashboard on Tableau Public →](https://public.tableau.com/app/profile/rashmita.bhati/viz/RetailSalesPerformanceDashboard_17834166118360/Dashboard1)

![Retail Sales Performance Dashboard](dashboard.png)

The dashboard has five views: Monthly Revenue Trend, Top 10 Countries by Revenue, Top 10 Products by Revenue, Monthly Order Volume, and Customer Value Segments (built with Level-of-Detail expressions).

## SQL Queries

The queries are numbered in run order:

| File | What it answers |
| :-- | :-- |
| `01_overview.sql` | Headline totals: revenue, orders, customers, date range |
| `02_monthly_revenue.sql` | Revenue by month (the seasonal trend) |
| `03_top_countries.sql` | Top 10 countries by revenue |
| `04_top_products.sql` | Top 10 products by revenue |
| `05_monthly_orders.sql` | Distinct order (invoice) volume by month |
| `06_customer_value_segments.sql` | Customer lifetime spend bucketed into VIP / High / Mid / Low |

## Python Analysis

`retail_churn_clv.ipynb` goes one step past the dashboard: it builds an **RFM segmentation**, a simple **customer-lifetime-value (CLV)** estimate, and a **churn** flag (customers inactive >90 days), then breaks churn and revenue down by segment. Run it locally with the cleaned CSV to render the tables and charts inline.

## How to Reproduce

1. Open **DB Browser for SQLite** → New Database → `retail.db`
2. File → Import → Table from CSV → import the cleaned CSV as table `online_retail`
3. Open each `.sql` file (Execute SQL tab) and run in order.
4. For the Python analysis: place the cleaned CSV as `online_retail_cleaned.csv` beside the notebook and run `retail_churn_clv.ipynb`.

## Repo Structure

```
retail-sales-dashboard/
├── README.md
├── PROJECT_STORY.md          <- 2-minute interview walkthrough
├── retail_churn_clv.ipynb    <- Python: RFM, CLV & churn
├── dashboard.png             <- dashboard screenshot
├── 01_overview.sql
├── 02_monthly_revenue.sql
├── 03_top_countries.sql
├── 04_top_products.sql
├── 05_monthly_orders.sql
└── 06_customer_value_segments.sql
```

*Figures are from the cleaned dataset used to build the Tableau dashboard; exact totals may shift slightly with different cleaning choices (returns/cancellations, null Customer IDs).*
