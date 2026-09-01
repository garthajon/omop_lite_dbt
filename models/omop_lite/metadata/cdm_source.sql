{{ config(alias="CDM_SOURCE") }}
select *
from {{ ref('cdm_source') }}
