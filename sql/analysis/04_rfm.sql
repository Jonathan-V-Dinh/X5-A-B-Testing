-- Not part of the core A/B test analysis. Included as an example of using
-- window functions (NTILE) for behavioral customer segmentation. Shows
-- recency, frequency, and monetary scoring per client, independent of
-- treatment/control group.

WITH client_txns AS (
    SELECT DISTINCT ON (transaction_id)
        transaction_id, client_id, transaction_datetime, purchase_sum
    FROM purchases
),
rfm_base AS (
    SELECT
        client_id,
        max(transaction_datetime) AS last_purchase,
        (SELECT max(transaction_datetime) FROM client_txns) - max(transaction_datetime) AS recency_interval,
        count(DISTINCT transaction_id) AS frequency,
        round(sum(purchase_sum), 2) AS monetary
    FROM client_txns
    GROUP BY client_id
),
rfm_scored AS (
    SELECT
        client_id,
        last_purchase,
        extract(day FROM recency_interval) AS recency_days,
        frequency,
        monetary,
        ntile(4) OVER (ORDER BY extract(day FROM recency_interval) DESC) AS recency_score,  -- 4 = most recent
        ntile(4) OVER (ORDER BY frequency ASC) AS frequency_score,                          -- 4 = most frequent
        ntile(4) OVER (ORDER BY monetary ASC) AS monetary_score                             -- 4 = highest spend
    FROM rfm_base
)
SELECT
    client_id,
    recency_days,
    frequency,
    monetary,
    recency_score,
    frequency_score,
    monetary_score,
    (recency_score + frequency_score + monetary_score) AS rfm_total_score
FROM rfm_scored
ORDER BY rfm_total_score DESC
LIMIT 20;