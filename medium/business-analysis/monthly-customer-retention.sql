
/*
=============================================================
Problem: Monthly Customer Retention Rate
Difficulty: Medium
Concepts: CTEs, Self Join, COUNT DISTINCT, CROSS JOIN

Problem Summary:
    Calculate the percentage of January customers who
    subscribed again in February 2026.

Approach:
    1. Count distinct January customers (denominator).
    2. Identify January customers returning in February.
    3. Combine both counts using CROSS JOIN.
    4. Calculate retention percentage safely.
=============================================================
*/

WITH denominator AS (
    SELECT
        COUNT(DISTINCT customer_id) AS total_customers
    FROM subscription
    WHERE subscription_date >= '2026-01-01'
      AND subscription_date < '2026-02-01'
),

numerator AS (
    SELECT
        COUNT(DISTINCT pm.customer_id) AS returning_customers
    FROM subscription pm
    JOIN subscription cm
        ON pm.customer_id = cm.customer_id
    WHERE pm.subscription_date >= '2026-01-01'
      AND pm.subscription_date < '2026-02-01'
      AND cm.subscription_date >= '2026-02-01'
      AND cm.subscription_date < '2026-03-01'
)

SELECT
    n.returning_customers,
    d.total_customers,
    ROUND(
        100.0 * n.returning_customers /
        NULLIF(d.total_customers, 0),
        2
    ) AS retention_rate
FROM numerator n
CROSS JOIN denominator d;
