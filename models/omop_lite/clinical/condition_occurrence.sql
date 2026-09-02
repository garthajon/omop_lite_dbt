{{
	config(
		materialized = 'table',
		tags = ['OMOP_LITE']
	)
}}
select *
from {{ ref('CONDITION_OCCURRENCE') }}
