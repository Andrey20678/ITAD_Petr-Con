with grouped as (
    select
        hr,
        count(*) as records_count,
        sum(cnt) as total_rentals,
        sum(casual) as total_casual,
        sum(registered) as total_registered,
        avg(cnt) as avg_demand,
        100.0 * sum(casual) / nullif(sum(cnt), 0) as casual_share_pct,
        100.0 * sum(registered) / nullif(sum(cnt), 0) as registered_share_pct
    from {{ ref('analysis_base') }}
    group by hr
)
select
    *,
    100.0 * total_rentals / nullif(sum(total_rentals) over (), 0) as percent_of_rentals
from grouped
