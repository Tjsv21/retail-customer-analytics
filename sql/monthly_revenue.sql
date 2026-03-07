-- Monthly Revenue Aggregation
-- Used for revenue trend analysis and forecasting

SELECT
    DATE_TRUNC('month', invoice_timestamp) AS year_month,

    SUM(quantity * unit_price) AS revenue,

    SUM(quantity * unit_price) / 1000000.0 AS revenue_millions

FROM retail_clean

GROUP BY year_month

ORDER BY year_month;