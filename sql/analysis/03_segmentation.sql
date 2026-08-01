-- From the tests in the Analysis Jupyter Notebook, there is a
-- statistically significant conversion lift overall (p < 0.0001), but no
-- significant difference in average revenue per client. This section checks
-- whether that conversion lift is consistent across age and gender groups,
-- or concentrated in specific segments.

-- Segment by Age Group
SELECT
    u.treatment_flg,
    CASE
        WHEN c.age BETWEEN 18 AND 90 THEN -- Filter out obscure invalid ages like -9999
            CASE
                WHEN c.age < 25 THEN '18-24'
                WHEN c.age < 35 THEN '25-34'
                WHEN c.age < 50 THEN '35-49'
                WHEN c.age < 65 THEN '50-64'
                ELSE '65+'
            END
        ELSE 'unknown/invalid'
    END AS age_bucket,
    count(*) AS n,
    sum(u.target) AS conversions,
    round(100.0 * sum(u.target) / count(*), 3) AS conversion_rate_pct
FROM uplift_train u
JOIN clients c ON u.client_id = c.client_id
GROUP BY u.treatment_flg, age_bucket
ORDER BY age_bucket, u.treatment_flg;
-- Raw pattern: conversion tends to increases with age . From about +1.1% 
-- in the 18-24 group up to +5.9% in the 65+ group, which stands out as 
-- notably larger than the rest.



-- Segment by Gender (Male, Female, Unknown)
SELECT
    u.treatment_flg,
    c.gender,
    count(*) AS n,
    sum(u.target) AS conversions,
    round(100.0 * sum(u.target) / count(*), 3) AS conversion_rate_pct
FROM uplift_train u
JOIN clients c ON u.client_id = c.client_id
GROUP BY u.treatment_flg, c.gender
ORDER BY c.gender, u.treatment_flg;
-- all three gender groups show a positive increase in conversion, with females 
-- showing the largest gap (+4.0%) compared to males (+2.9%) and unknown 
-- (+2.9%). Will do signifigance testing on both segments before making any conclusions

