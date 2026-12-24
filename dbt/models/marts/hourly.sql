select
    dteday,
    hr,
    season,
    yr,
    mnth,
    holiday,
    weekday,
    workingday,
    weathersit,
    temp,
    atemp,
    hum,
    windspeed,
    casual,
    registered,
    cnt,
    quality_weathersit_in_domain_violated as bad_weather_flag
from {{ ref('staging') }}
