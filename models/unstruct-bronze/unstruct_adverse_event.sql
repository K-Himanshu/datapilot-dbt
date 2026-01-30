{{config(alias = 'adverse_event')}}

WITH source AS (
    SELECT * FROM {{ ref('pat_toxicity') }}
)
SELECT 
    patient_id,
    tox_name AS adverse_event_name,
    tox_val AS adverse_event_value,
    onset AS adverse_event_onset,
    drug_name AS associated_drug_name,
    recorded_date AS adverse_event_recorded_date,
    rec_src AS record_source,
    load_dts AS load_datetime,
    master_prac_id AS master_practice_id
    FROM source