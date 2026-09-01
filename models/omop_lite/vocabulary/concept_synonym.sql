{{ config(alias="CONCEPT_SYNONYM") }}
select *
from {{ ref('concept_synonym') }}
