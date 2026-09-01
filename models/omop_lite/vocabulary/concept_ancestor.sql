{{ config(alias="CONCEPT_ANCESTOR") }}
select *
from {{ ref('concept_ancestor') }}
