-- RFM Segmentation Analysis
-- Calculates Recency, Frequency, and Monetary value for each customer

SELECT
    customer_id,
    MAX(invoice_timestamp) AS last_purchase_date,

    -- Recency: days since last purchase
    DATE_PART('day', CURRENT_DATE - MAX(invoice_timestamp)) AS recency,

    -- Frequency: number of unique orders
    COUNT(DISTINCT invoice_no) AS frequency,

    -- Monetary: total revenue generated
    SUM(quantity * unit_price) AS monetary

FROM retail_clean

GROUP BY customer_id
ORDER BY monetary DESC;