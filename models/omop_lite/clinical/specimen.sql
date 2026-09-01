{{ config(alias="SPECIMEN") }}
select *
from {{ ref('specimen') }}
