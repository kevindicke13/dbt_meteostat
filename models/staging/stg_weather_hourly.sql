WITH hourly_raw AS (
					SELECT airport_code
							,station_id
							,JSON_ARRAY_ELEMENTS(extracted_data -> 'data') AS json_data
					FROM  {{ source('weather_data', 'weather_hourly_raw') }}		
),
hourly_flattened AS (
					SELECT airport_code
							,station_id
							,(json_data ->> 'time')::DATE AS date
							,(json_data ->> 'temp')::NUMERIC AS avg_temp_c
							,(json_data ->> 'dwpt')::NUMERIC AS precipitation_mm
							,(json_data ->> 'rhum')::NUMERIC::INTEGER AS max_snow_mm
							,(json_data ->> 'prcp')::NUMERIC::INTEGER AS avg_wind_direction
							,(json_data ->> 'snow')::NUMERIC AS avg_wind_speed
							,(json_data ->> 'wdir')::NUMERIC AS avg_peakgust
							,(json_data ->> 'wspd')::NUMERIC AS avg_pressure_hpa
							,(json_data ->> 'wpgt')::NUMERIC::INTEGER AS sun_minutes
							,(json_data ->> 'pres')::NUMERIC AS air_pressur
							,(json_data ->> 'tsun')::NUMERIC::INTEGER AS sunshine_min
							,(json_data ->> 'coco')::NUMERIC::integer AS con_code
						FROM hourly_raw
)
SELECT * FROM hourly_flattened