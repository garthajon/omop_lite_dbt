{{ config(alias="CONCEPT_CLASS") }}
select *
from {{ ref('concept_class') }}
