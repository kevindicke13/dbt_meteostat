with airports_order as (
    select faa,
           name,
           city, 
           country, 
           region, 
           lat, 
           lon, 
           alt, 
           tz, 
           dst
    from  {{ ref('stg_airports') }}
)
select * from airports_order   