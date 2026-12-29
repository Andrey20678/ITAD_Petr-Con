{{ config(materialized='ephemeral') }}

with source_data as (
    select
        *,
        count(*) over (partition by dteday, hr) as key_cnt
    from {{ source('raw', 'hour') }}
)
select
    *,
    key_cnt > 1 as duplicate_key,
    dteday is null
        or hr is null
        or cnt is null
        or casual is null
        or registered is null as missing_required,
    coalesce(hr < 0 or hr > 23, false) as bad_hr_range,
    coalesce(cnt <> casual + registered, false) as bad_cnt_sum,
    coalesce(cnt < 0 or casual < 0 or registered < 0, false) as negative_counts,
    coalesce(
        weathersit is null or weathersit not in (1, 2, 3, 4)
        or season is null or season not in (1, 2, 3, 4)
        or weekday is null or weekday not in (0, 1, 2, 3, 4, 5, 6),
        true
    ) as bad_domain
from source_data
