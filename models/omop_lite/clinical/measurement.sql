{{ config(alias="MEASUREMENT") }}
select *
from {{ ref('measurement') }}
