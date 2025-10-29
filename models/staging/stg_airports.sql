WITH airports_regions_join AS (
					SELECT *
					FROM  {{source('flights_data', 'airports')}}		
                    left join {{source('flights_data', 'regions')}}
                    using (country)
)
select * from airports_regions_join
