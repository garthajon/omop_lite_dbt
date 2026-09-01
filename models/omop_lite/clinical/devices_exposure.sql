{{ config(alias="DEVICES_EXPOSURE") }}
select *
from {{ ref('devices_exposure') }}
