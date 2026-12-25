WITH daily_weather as (
    select 
    date(time) as daily_weather ,
    weather,
    temp,
    pressure,
    humidity,
    clouds
    from {{ source('demo', 'weather') }}
    limit 10
),
daily_weather_agg as (
select
daily_weather,
weather,
ROUND(AVG(pressure),2) as avg_pressure,
ROUND(AVG(HUMIDITY),2) as avg_humidity,
ROUND(AVG(TEMP),2) as avg_temp,
ROUND(AVG(CLOUDS),2) as avg_clouds
from daily_weather
group by daily_weather,weather
QUALIFY ROW_NUMBER()OVER (PARTITION BY daily_weather ORDER BY COUNT(WEATHER) DESC) = 1
)

select * from daily_weather_agg