select *
from (
    select
        *,
        count(*) over (partition by dteday, hr) as key_cnt
    from {{ ref('staging') }}
)
where key_cnt > 1
   or dteday is null
   or hr is null
   or cnt is null
   or casual is null
   or registered is null
   or hr < 0
   or hr > 23
   or cnt <> casual + registered
   or cnt < 0
   or casual < 0
   or registered < 0
