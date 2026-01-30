{{config(alias = 'cancer_patient')}}

  SELECT
  SHA2(
    CONCAT_WS(
      '||',
      COALESCE(patient_id::STRING, ''),
      COALESCE(master_practice_id::STRING, '')
    ),
    256
  ) AS cp_key, *
   FROM {{ref('cancer_patients_silver')}}
  
