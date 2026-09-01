{{ config(alias="CONCEPT_RELATIONSHIP") }}
select *
from {{ ref('concept_relationship') }}
