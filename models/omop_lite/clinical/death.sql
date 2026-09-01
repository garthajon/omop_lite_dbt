{{ config(alias="DEATH") }}
select *
from {{ ref('death') }}
