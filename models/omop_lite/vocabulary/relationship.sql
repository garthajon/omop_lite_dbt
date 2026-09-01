{{ config(alias="RELATIONSHIP") }}
select *
from {{ ref('relationship') }}
