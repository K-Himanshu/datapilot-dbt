{{config(alias = 'cancer_patient')}}

WITH source AS (
    SELECT * FROM {{ref('patients')}}
)

SELECT 
    patient_id,
    dateofbirth AS date_of_birth,
    dateofdeath AS date_of_death,
    master_prac_id AS master_practice_id,
    medicare_beneficiary_id AS medicare_id,
    sexual_orientation,
    disability_status_concentration,
    disability_status_grooming,
    disability_status_hearing,
    preferred_language 
    FROM source