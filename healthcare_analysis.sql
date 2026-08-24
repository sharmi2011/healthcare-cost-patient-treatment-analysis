CREATE DATABASE healthcare_analysis;
SHOW DATABASES;
USE healthcare_analysis;
SHOW TABLES;
SELECT COUNT(*) AS total_rows
FROM healthcare_data;
DESCRIBE healthcare_data;
SELECT `Date of Admission`, `Discharge Date`
FROM healthcare_data
LIMIT 5;
ALTER TABLE healthcare_data
MODIFY `Date of Admission` DATE;
ALTER TABLE healthcare_data
MODIFY `Discharge Date` DATE;
SELECT 
    `Medical Condition`,
    COUNT(*) AS patient_count
FROM healthcare_data
GROUP BY `Medical Condition`
ORDER BY patient_count DESC;
SELECT
    `Medical Condition`,
    SUM(`Billing Amount`) AS total_billing
FROM healthcare_data
GROUP BY `Medical Condition`
ORDER BY total_billing DESC;
SELECT
    `Medical Condition`,
    COUNT(*) AS patient_count,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing
FROM healthcare_data
GROUP BY `Medical Condition`
ORDER BY avg_billing DESC;
SELECT
    Hospital,
    COUNT(*) AS patient_count
FROM healthcare_data
GROUP BY Hospital
ORDER BY patient_count DESC
LIMIT 10;
SELECT
    Hospital,
    COUNT(*) AS patient_count,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_data
GROUP BY Hospital
HAVING COUNT(*) >= 20
ORDER BY avg_billing DESC
LIMIT 10;
SELECT
    `Admission Type`,
    COUNT(*) AS patient_count,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing
FROM healthcare_data
GROUP BY `Admission Type`
ORDER BY patient_count DESC;
SELECT
    `Insurance Provider`,
    COUNT(*) AS patient_count,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing
FROM healthcare_data
GROUP BY `Insurance Provider`
ORDER BY total_billing DESC;
SELECT
    `Medical Condition`,
    COUNT(*) AS patient_count,
    ROUND(AVG(`Length of Stay`), 2) AS avg_length_of_stay,
    MAX(`Length of Stay`) AS max_length_of_stay
FROM healthcare_data
GROUP BY `Medical Condition`
ORDER BY avg_length_of_stay DESC;
SELECT
    `Admission Type`,
    COUNT(*) AS patient_count,
    ROUND(AVG(`Length of Stay`), 2) AS avg_length_of_stay,
    MIN(`Length of Stay`) AS min_stay,
    MAX(`Length of Stay`) AS max_stay
FROM healthcare_data
GROUP BY `Admission Type`
ORDER BY avg_length_of_stay DESC;
SELECT
    DATE_FORMAT(`Date of Admission`, '%Y-%m') AS month,
    COUNT(*) AS patient_count,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_data
GROUP BY DATE_FORMAT(`Date of Admission`, '%Y-%m')
ORDER BY month;
SELECT
    YEAR(`Date of Admission`) AS admission_year,
    COUNT(*) AS patient_count,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_data
GROUP BY YEAR(`Date of Admission`)
ORDER BY admission_year;
SELECT
    CASE
        WHEN `Length of Stay` <= 7 THEN 'Short Stay'
        WHEN `Length of Stay` <= 14 THEN 'Medium Stay'
        ELSE 'Long Stay'
    END AS stay_category,
    COUNT(*) AS patient_count,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_data
GROUP BY stay_category
ORDER BY patient_count DESC;
SELECT
    CASE
        WHEN `Length of Stay` <= 7 THEN 'Short Stay'
        WHEN `Length of Stay` <= 14 THEN 'Medium Stay'
        ELSE 'Long Stay'
    END AS stay_category,
    COUNT(*) AS patient_count,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing
FROM healthcare_data
GROUP BY stay_category
ORDER BY avg_billing DESC;
SELECT
    Name,
    Age,
    `Medical Condition`,
    `Admission Type`,
    `Billing Amount`,
    `Length of Stay`
FROM healthcare_data
WHERE `Billing Amount` > (
    SELECT AVG(`Billing Amount`)
    FROM healthcare_data
)
ORDER BY `Billing Amount` DESC
LIMIT 20;
SELECT DISTINCT `Name`
FROM healthcare_data
LIMIT 20;
SELECT
    `Medical Condition`,
    COUNT(*) AS high_billing_patients
FROM healthcare_data
WHERE `Billing Amount` > (
    SELECT AVG(`Billing Amount`)
    FROM healthcare_data
)
GROUP BY `Medical Condition`
ORDER BY high_billing_patients DESC;
SELECT
    `Admission Type`,
    COUNT(*) AS high_billing_patients,
    ROUND(AVG(`Billing Amount`), 2) AS avg_high_billing
FROM healthcare_data
WHERE `Billing Amount` > (
    SELECT AVG(`Billing Amount`)
    FROM healthcare_data
)
GROUP BY `Admission Type`
ORDER BY high_billing_patients DESC;
SELECT
    COUNT(*) AS total_patients,

    SUM(CASE
        WHEN `Length of Stay` <= 7 THEN 1
        ELSE 0
    END) AS short_stay,

    SUM(CASE
        WHEN `Length of Stay` BETWEEN 8 AND 14 THEN 1
        ELSE 0
    END) AS medium_stay,

    SUM(CASE
        WHEN `Length of Stay` >= 15 THEN 1
        ELSE 0
    END) AS long_stay

FROM healthcare_data;
SELECT
    `Admission Type`,
    COUNT(*) AS patient_count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_data),
        2
    ) AS patient_percentage
FROM healthcare_data
GROUP BY `Admission Type`
ORDER BY patient_count DESC;
SELECT
    `Admission Type`,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing,
    ROUND(
        SUM(`Billing Amount`) * 100.0 /
        (SELECT SUM(`Billing Amount`) FROM healthcare_data),
        2
    ) AS billing_percentage
FROM healthcare_data
GROUP BY `Admission Type`
ORDER BY billing_percentage DESC;
SELECT
    Hospital,
    COUNT(*) AS patient_count,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_data
GROUP BY Hospital
ORDER BY total_billing DESC
LIMIT 10;
SELECT
    Doctor,
    COUNT(*) AS patient_count
FROM healthcare_data
GROUP BY Doctor
ORDER BY patient_count DESC
LIMIT 10;
SELECT
    Doctor,
    COUNT(*) AS patient_count,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing
FROM healthcare_data
GROUP BY Doctor
HAVING COUNT(*) >= 20
ORDER BY total_billing DESC
LIMIT 10;
SELECT
    `Insurance Provider`,
    `Medical Condition`,
    COUNT(*) AS patient_count,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_data
GROUP BY
    `Insurance Provider`,
    `Medical Condition`
ORDER BY patient_count DESC;
SELECT
    `Medical Condition`,
    ROUND(AVG(`Billing Amount`), 2) AS condition_avg_billing,
    ROUND(
        AVG(`Billing Amount`) -
        (SELECT AVG(`Billing Amount`) FROM healthcare_data),
        2
    ) AS difference_from_overall
FROM healthcare_data
GROUP BY `Medical Condition`
ORDER BY difference_from_overall DESC;
WITH hospital_billing AS (
    SELECT
        Hospital,
        COUNT(*) AS patient_count,
        ROUND(SUM(`Billing Amount`), 2) AS total_billing
    FROM healthcare_data
    GROUP BY Hospital
)

SELECT
    Hospital,
    patient_count,
    total_billing,
    RANK() OVER (ORDER BY total_billing DESC) AS billing_rank
FROM hospital_billing
ORDER BY billing_rank;
WITH condition_billing AS (
    SELECT
        `Medical Condition`,
        COUNT(*) AS patient_count,
        ROUND(AVG(`Billing Amount`), 2) AS avg_billing
    FROM healthcare_data
    GROUP BY `Medical Condition`
)

SELECT
    `Medical Condition`,
    patient_count,
    avg_billing
FROM condition_billing
WHERE avg_billing > (
    SELECT AVG(`Billing Amount`)
    FROM healthcare_data
)
ORDER BY avg_billing DESC;
SELECT
    COUNT(*) AS total_patients,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
    ROUND(AVG(`Length of Stay`), 2) AS avg_length_of_stay,
    MIN(`Length of Stay`) AS shortest_stay,
    MAX(`Length of Stay`) AS longest_stay
FROM healthcare_data;