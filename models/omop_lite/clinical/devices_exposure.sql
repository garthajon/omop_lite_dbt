{{
	config(
		materialized = 'table',
		tags = ['OMOP_LITE']
	)
}}
select *
from {{ ref('DEVICES_EXPOSURE') }}
