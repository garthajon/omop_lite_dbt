{{ config(alias="CONDITION_OCCURRENCE") }}
select *
from {{ ref('condition_occurrence') }}
