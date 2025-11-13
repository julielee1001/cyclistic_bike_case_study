-- drop all null values in station end and start names
DELETE FROM biking_data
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

-- grouping by month data
SELECT extract(MONTH from started_at) AS month_started, extract(MONTH from ended_at) as month_ended, COUNT(*) as num_of_rides 
from biking_data
group by month_started, month_ended;

-- add start_date, end_date, start_time, end_time columns
alter table biking_data
add start_date VARCHAR(255),
add end_date VARCHAR(255),
add start_time VARCHAR(255),
add end_time VARCHAR(255);

UPDATE biking_data
SET
  start_date = started_at::date,
  end_date   = ended_at::date,
  start_time = started_at::time,
  end_time   = ended_at::time;

-- set data into new columns
UPDATE biking_data
set
start_date = cast(started_at as date),
end_date = cast(ended_at as date),
start_time = cast(started_at as time),
end_time = cast(ended_at as time);
	
-- add column for ride_length
ALTER TABLE biking_data
add total_minutes int;

-- set value of time difference to new column
UPDATE biking_data
set total_minutes = EXTRACT(EPOCH FROM (ended_at - started_at)) / 60;

SELECT (EXTRACT(EPOCH FROM (ended_at - started_at)) / 60) AS ride_length from biking_data;

-- find weekday name
ALTER TABLE biking_data
add week_day VARCHAR(255);

UPDATE biking_data

-- overall distribution of riders
SELECT member_casual, COUNT(*) AS rider_count from biking_data
group by member_casual;

SET week_day = TO_CHAR(started_at, 'Day');

-- riders and their choice of bike
SELECT member_casual, rideable_type, 
COUNT(*) AS rider_count from biking_data
group by rideable_type, member_casual;

-- on average, casuals use the bikes for longer 
SELECT member_casual, AVG(total_minutes) as ride_length
from biking_data
group by member_casual;

-- find most popular months for annual riders
Select extract(MONTH from started_at) as month,
COUNT(*) as ride_count,
member_casual
from biking_data
where member_casual = 'member'
group by month, member_casual
order by month;

-- find most popular months for casual riders
Select extract(MONTH from started_at) as month,
COUNT(*) as ride_count,
member_casual
from biking_data
where member_casual = 'casual'
group by month, member_casual
order by month;

-- find total rides per day for casual
SELECT member_casual, COUNT(*) as num_rides, week_day
from biking_data
WHERE member_casual = 'casual'
GROUP BY member_casual, week_day
ORDER BY week_day;

-- find total rides per day for member
SELECT member_casual, COUNT(*) as num_rides, week_day
from biking_data
WHERE member_casual = 'member'
GROUP BY member_casual, week_day
ORDER BY week_day;