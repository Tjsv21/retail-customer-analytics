-- Customer Cohort Analysis
-- Groups customers by first purchase month

WITH customer_cohort AS (
    SELECT
        customer_id,
        MIN(DATE_TRUNC('month', invoice_timestamp)) AS cohort_month
    FROM retail_clean
    GROUP BY customer_id
),

customer_activity AS (
    SELECT
        rc.customer_id,
        DATE_TRUNC('month', rc.invoice_timestamp) AS activity_month,
        cc.cohort_month
    FROM retail_clean rc
    JOIN customer_cohort cc
    ON rc.customer_id = cc.customer_id
)

SELECT
    cohort_month,
    activity_month,

    DATE_PART(
        'month',
        AGE(activity_month, cohort_month)
    ) + 1 AS cohort_index,

    COUNT(DISTINCT customer_id) AS active_customers

FROM customer_activity

GROUP BY
    cohort_month,
    activity_month

ORDER BY
    cohort_month,
    activity_month;

-- Month Cross Check
SELECT COUNT(DISTINCT cohort_month)
FROM (
    SELECT MIN(DATE_TRUNC('month', invoice_timestamp)) AS cohort_month
    FROM retail_clean
    GROUP BY customer_id
) t;