{{config(alias = 'cancer_patient')}}

SELECT 
    p.patient_id,
    p.dateofbirth AS date_of_birth,
    p.dateofdeath AS date_of_death,
    p.master_prac_id AS master_practice_id,
    p.medicare_beneficiary_id AS medicare_id,
    p.sexual_orientation,
    p.disability_status_concentration,
    p.disability_status_grooming,
    p.disability_status_hearing,
    p.preferred_language FROM {{ ref('base_tp__patients') }} AS p