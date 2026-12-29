-- overall 30 day readmission rate
SELECT
    COUNT(*) AS total_patients,
    SUM(readmit30) AS readmitted_30d,
    ROUND(100.0 * AVG(readmit30), 2) AS readmit_rate
FROM clean;

-- by prior inpatient visits
SELECT
    CASE
        WHEN number_inpatient >= 3 THEN '3+'
        ELSE number_inpatient
    END AS prior_inpatient,
    COUNT(*) AS patients,
    SUM(readmit30) AS readmitted_30d,
    ROUND(100.0 * AVG(readmit30), 2) AS readmit_rate
FROM clean
GROUP BY prior_inpatient
ORDER BY prior_inpatient;

-- by age
SELECT
    age,
    COUNT(*) AS patients,
    SUM(readmit30) AS readmitted_30d,
    ROUND(100.0 * AVG(readmit30), 2) AS readmit_rate
FROM clean
GROUP BY age
ORDER BY age;

-- by race
SELECT
    race,
    COUNT(*) AS patients,
    SUM(readmit30) AS readmitted_30d,
    ROUND(100.0 * AVG(readmit30), 2) AS readmit_rate
FROM clean
GROUP BY race
ORDER BY readmit_rate DESC;
