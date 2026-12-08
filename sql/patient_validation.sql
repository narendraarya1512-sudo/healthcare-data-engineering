
-- Project: Healthcare Data Engineering
-- Task: Patient Data Validation

SELECT
    person_id,
    gender_source_value,
    year_of_birth
FROM
    `bigquery-public-data.cms_synthetic_patient_data_omop.person`
WHERE
    gender_source_value = '1';

-- Task: Identify missing Patient IDs

SELECT
    COUNT(*) AS missing_patient_id_count
FROM
    `bigquery-public-data.cms_synthetic_patient_data_omop.person`
WHERE
    person_id IS NULL;
