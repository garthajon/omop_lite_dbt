{{ config(alias="DOMAIN") }}
select *
from {{ ref('domain') }}
