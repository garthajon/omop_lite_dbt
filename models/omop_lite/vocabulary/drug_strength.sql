{{ config(alias="DRUG_STRENGTH") }}
select *
from {{ ref('drug_strength') }}
