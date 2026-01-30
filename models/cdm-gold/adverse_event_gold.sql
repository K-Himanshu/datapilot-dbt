{{config(alias = 'adverse_event')}}


  SELECT
  SHA2(
    CONCAT_WS(
      '||',
      COALESCE(patient_id::STRING, ''),
      COALESCE(master_practice_id::STRING, '')
    ),
    256
  ) AS ae_key, *
 FROM {{ref('adverse_event_silver')}}
  
