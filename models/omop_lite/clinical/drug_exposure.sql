{{ config(alias="DRUG_EXPOSURE") }}
select *
from {{ ref('drug_exposure') }}
