-- Primary Test Data: Conversion rate by group
SELECT 
    treatment_flg, 
    count(*) AS n, 
    sum(target) AS conversions,
    round(100.0 * sum(target) / count(*), 5) AS conversion_rate_pct
FROM uplift_train 
GROUP BY treatment_flg;
-- Control Group: 60,363/100,028 | 60.32801% Conversion Rate
-- Treatment group: 63639/99,981 | 63.65109% Conversion Rate

-- Secondary Test Data: Average Revenue per customer in each group.
WITH txn_level AS (
    SELECT DISTINCT ON (transaction_id)
        transaction_id, client_id, purchase_sum
    FROM purchases
),
client_revenue AS (
    SELECT client_id, sum(purchase_sum) AS total_revenue
    FROM txn_level
    GROUP BY client_id
)
SELECT
    u.treatment_flg,
    count(DISTINCT u.client_id) AS n_clients,
    round(coalesce(sum(cr.total_revenue), 0), 2) AS total_revenue,
    round(coalesce(avg(cr.total_revenue), 0), 2) AS avg_revenue_per_client
FROM uplift_train u
LEFT JOIN client_revenue cr ON u.client_id = cr.client_id
GROUP BY u.treatment_flg;
-- The Control group's members spend an average of 8,569.27 Russian Rubles
-- The Treatment group's members spend an average of 8625.65 Russian Rubles

-- Individual Revenue Data for Welch's T test
WITH txn_level AS (
    SELECT DISTINCT ON (transaction_id)
        transaction_id, client_id, purchase_sum
    FROM purchases
),
client_revenue AS (
    SELECT client_id, sum(purchase_sum) AS total_revenue
    FROM txn_level
    GROUP BY client_id
)
SELECT
    u.client_id,
    u.treatment_flg,
    coalesce(cr.total_revenue, 0) AS revenue
FROM uplift_train u
LEFT JOIN client_revenue cr ON u.client_id = cr.client_id;