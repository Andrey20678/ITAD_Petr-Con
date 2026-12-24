select
    * exclude (
        key_cnt,
        duplicate_key,
        missing_required,
        bad_hr_range,
        bad_cnt_sum,
        negative_counts,
        bad_domain
    ),
    bad_domain as quality_weathersit_in_domain_violated
from {{ ref('checked_hours') }}
where not (
    duplicate_key
    or missing_required
    or bad_hr_range
    or bad_cnt_sum
    or negative_counts
)
