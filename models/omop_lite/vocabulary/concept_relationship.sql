{{
	config(
		materialized = 'table',
		tags = ['OMOP_LITE']
	)
}}
select *
from {{ ref('CONCEPT_RELATIONSHIP') }}
