{{config(alias = 'adverse_event')}}

WITH union_sources AS (
    {{ dbt_utils.union_relations(
        relations = [
            ref('tp_adverse_event'),
            ref('unstruct_adverse_event')
        ]
    )}}
)
SELECT * FROM union_sources