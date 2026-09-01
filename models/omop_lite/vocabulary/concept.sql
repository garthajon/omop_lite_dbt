{{ config(alias="CONCEPT") }}
select *
from {{ ref('concept') }}
