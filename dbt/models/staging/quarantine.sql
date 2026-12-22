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
    concat(
        case when duplicate_key then 'hour_key_unique;' else '' end,
        case when missing_required then 'required_fields_present;' else '' end,
        case when bad_hr_range then 'hr_in_range;' else '' end,
        case when bad_cnt_sum then 'cnt_equals_casual_plus_registered;' else '' end,
        case when negative_counts then 'non_negative_counts;' else '' end
    ) as quality_rule_ids,
    concat(
        case when duplicate_key then 'Дубликат ключа (dteday, hr); ' else '' end,
        case when missing_required then 'Пропуски в обязательных полях; ' else '' end,
        case when bad_hr_range then 'Час вне диапазона 0..23; ' else '' end,
        case when bad_cnt_sum then 'cnt не равен casual + registered; ' else '' end,
        case when negative_counts then 'Отрицательные счётчики; ' else '' end
    ) as quarantine_reason
from {{ ref('checked_hours') }}
where duplicate_key
   or missing_required
   or bad_hr_range
   or bad_cnt_sum
   or negative_counts
