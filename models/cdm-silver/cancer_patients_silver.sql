{{config(alias = 'cancer_patients')}}

WITH union_sources AS (
            {{ dbt_utils.union_relations(
            relations=[
                ref('tp_cancer_patients'),
                ref('unstruct_cancer_patients')
            ]
        ) }}
)
SELECT * FROM union_sources