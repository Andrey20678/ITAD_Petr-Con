with hourly_by_day as (
    select
        dteday,
        sum(cnt) as hourly_cnt,
        sum(casual) as hourly_casual,
        sum(registered) as hourly_registered
    from {{ ref('hourly') }}
    group by dteday
)
select
    d.dteday,
    d.cnt as day_cnt,
    h.hourly_cnt
from {{ ref('day_reference') }} as d
left join hourly_by_day as h on d.dteday = h.dteday
where h.dteday is null
   or d.cnt <> h.hourly_cnt
   or d.casual <> h.hourly_casual
   or d.registered <> h.hourly_registered
