select *
from (
    select
        (select count(*) from {{ ref('staging') }}) as staging_rows,
        (select count(*) from {{ ref('hourly') }}) as mart_rows,
        (select count(distinct (dteday, hr)) from {{ ref('hourly') }}) as distinct_keys
)
where staging_rows <> mart_rows
   or mart_rows <> distinct_keys
