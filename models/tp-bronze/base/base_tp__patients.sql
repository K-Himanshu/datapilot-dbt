WITH source AS (

  SELECT * FROM {{ source('tp_source_snowflake', 'PATIENTS') }}

),

renamed AS (

SELECT
patient_id,
dateofbirth,
dateofdeath,
master_prac_id,
medicare_beneficiary_id,
sexual_orientation,
disability_status_concentration,
disability_status_grooming,
disability_status_hearing,
preferred_language
FROM source

)

SELECT * FROM renamed