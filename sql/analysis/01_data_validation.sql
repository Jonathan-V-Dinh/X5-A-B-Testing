-- SRM check: raw treatment/control counts
SELECT
    treatment_flg,
    count(*) AS n,
    round(100.0 * count(*) / sum(count(*)) OVER (), 2) AS percent
FROM uplift_train
GROUP BY treatment_flg;
-- ~50.02% in control and ~49.98% in the treatment, basically equal
-- chi-square test run in Python with these raw results

SELECT
    count(*) FILTER (WHERE client_id IS NULL) AS null_client_id,
    count(*) FILTER (WHERE age IS NULL) AS null_age,
    count(*) FILTER (WHERE gender IS NULL) AS null_gender
FROM clients;

SELECT
    count(*) FILTER (WHERE treatment_flg IS NULL) AS null_treatment,
    count(*) FILTER (WHERE target IS NULL) AS null_target
FROM uplift_train;

-- No NULL values in clients or uplift_train

SELECT gender, count(*) FROM clients GROUP BY gender;
-- 147,649 Females, 66,807 Males, and 185706 Unknown 

SELECT min(age), max(age) FROM clients;
-- Age ranges from -7491 to 1901, very weird numbers, Note to filter incase we actually use age

SELECT client_id, count(*) 
FROM clients 
GROUP BY client_id 
HAVING count(*) > 1;
-- No duplicate client_id

SELECT 
    (SELECT count(*) FROM clients) AS total_clients,
    (SELECT count(*) FROM uplift_train) AS clients_in_test,
    round(100.0 * (SELECT count(*) FROM uplift_train) / (SELECT count(*) FROM clients), 2) AS pct_in_test;
-- The test only contains ~50% of the clinets, 400,162 total clients and 200,039 are included in the test.

SELECT count(*) 
FROM uplift_train u
LEFT JOIN clients c ON u.client_id = c.client_id
WHERE c.client_id IS NULL;
-- All data from uplift is in clients aswell, Alot of these checks are expected to be 0 because the data cames straight from a competition, but it's still good practice

SELECT 
    count(*) FILTER (WHERE first_redeem_date IS NULL) AS never_redeemed,
    count(*) AS total,
    round(100.0 * count(*) FILTER (WHERE first_redeem_date IS NULL) / count(*), 2) AS pct_never_redeemed
FROM clients;
-- 8.86% of the loyalty members never redeem/use their points