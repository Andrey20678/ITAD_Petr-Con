{{ config(materialized='ephemeral') }}

select *
from {{ ref('hourly') }}
where dteday >= date '{{ var("period_start") }}'
  and dteday < date '{{ var("period_end") }}'
