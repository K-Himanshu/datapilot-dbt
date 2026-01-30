
WITH source AS (

  SELECT * FROM {{ source('tp_source_snowflake', 'PATIENT_TOXICITY') }}

),

renamed AS (

SELECT
patient_id, 
tox_name,
tox_val,
onset,
drug_name,
recorded_date,
rec_src,
load_dts,
master_prac_id
FROM source

)

SELECT * FROM renamed