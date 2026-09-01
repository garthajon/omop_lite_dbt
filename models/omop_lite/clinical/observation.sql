{{ config(alias="OBSERVATION") }}
select *
from {{ ref('observation') }}
