{{ config(alias="PERSON") }}
select *
from {{ ref('person') }}
