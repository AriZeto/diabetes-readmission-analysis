DROP TABLE IF EXISTS clean;
CREATE TABLE clean AS
WITH first_visits AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY patient_nbr
            ORDER BY encounter_id
        ) AS rn
    FROM diabetic_data
)
SELECT
    *,
    CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END AS readmit30
FROM first_visits
WHERE rn = 1
  -- drop expired/hospice discharges
  AND discharge_disposition_id NOT IN (11, 13, 14, 19, 20);

SELECT COUNT(*) AS total_rows
FROM clean;