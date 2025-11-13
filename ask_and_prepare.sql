CREATE TABLE biking_data (
	id serial PRIMARY KEY,
	ride_id VARCHAR (255),
	rideable_type VARCHAR(255),
	started_at TIMESTAMP,
	ended_at TIMESTAMP,
	start_station_name VARCHAR(255),
	start_station_id VARCHAR(255),
	end_station_name VARCHAR(255),
	end_station_id VARCHAR(255),
	start_lat DECIMAL(8,6),
	start_lng DECIMAL(9,6),
	end_lat DECIMAL(8,6),
	end_lng DECIMAL(9,6),
	member_casual VARCHAR(255)
);

-- After creating the table, I imported csv files

-- Firstly, general data exploration:
SELECT * FROM biking_data; -- to see the data as a whole

-- figure out how many rideable_types
SELECT rideable_type
from biking_data
GROUP BY rideable_type;

-- distribution of members and their rideable types
SELECT member_casual, rideable_type, COUNT(member_casual)
from biking_data
where member_casual = 'member'
GROUP BY rideable_type, member_casual;

-- distribution of casuals and their rideable types
SELECT member_casual, rideable_type, COUNT(member_casual)
from biking_data
where member_casual = 'casual'
GROUP BY rideable_type, member_casual;

-- ensure data consistency for ride length
SELECT LENGTH(ride_id)
from biking_data 
group by LENGTH(ride_id);

-- Start/End Dates and Start/End Times separated
SELECT 
	CAST(started_at AS date) AS start_date,
	CAST(started_at AS time) AS start_time,
	CAST(ended_at AS date) AS end_date,
	CAST(ended_at AS time) AS end_time
 FROM biking_data
 ORDER BY start_date;
 
-- find null values
SELECT * from biking_data 
where ride_id is NULL
or rideable_type is NULL
or started_at is NULL
or ended_at is NULL
or start_station_id is null
or end_station_id is null
or start_station_name is null
or end_station_name is null
or start_lat is null
or start_lng is null
or end_lat is null
or end_lng is null
or member_casual is null;

-- grouping stations
SELECT start_station_name, COUNT(ride_id) AS number_of_riders from biking_data
WHERE member_casual = 'casual'
GROUP BY start_station_name;

SELECT end_station_name, COUNT(ride_id) AS number_of_ from biking_data
GROUP BY start_station_name;
