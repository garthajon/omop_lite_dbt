{{ config(alias="VOCABULARY") }}
select *
from {{ ref('vocabulary') }}
