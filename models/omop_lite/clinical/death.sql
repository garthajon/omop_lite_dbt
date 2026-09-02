{{ config(alias="DEATH") }}
select *
from {{ ref('DEATH') }}
