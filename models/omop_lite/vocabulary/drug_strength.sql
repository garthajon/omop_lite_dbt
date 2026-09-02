{{
	config(
		materialized = 'table',
		tags = ['OMOP_LITE']
	)
}}
select *
from {{ ref('DRUG_STRENGTH') }}
