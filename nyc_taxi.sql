use [sql works]

select * from cleaned_NYCtaxi

select count(*) from cleaned_NYCtaxi


SELECT COLUMN_NAME, DATA_TYPE 
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_NAME = 'cleaned_NYCtaxi'


--avg total fare 

select avg(total_amount) from cleaned_NYCtaxi

-- avg total fare on weekdays and weekends

select is_weekend, avg(total_amount) as avg_fare
from cleaned_NYCtaxi
group by is_weekend
order by avg_fare desc


--Which pickup borough has the highest average taxi fare?

select PU_Borough, avg(total_amount) as avg_fare
from cleaned_NYCtaxi
group by PU_Borough
order by avg_fare desc


--Which pickup–dropoff pair had the highest taxi demand

select  PU_Borough, DO_Borough, count(*) as trip_count
from cleaned_NYCtaxi
GROUP BY PU_Borough, DO_Borough
order by trip_count desc


---- in zone pair
select PU_Zone, DO_Zone, count(*) as trip_count
from cleaned_NYCtaxi
group by PU_Zone, DO_Zone
order by trip_count desc


--- which pickup zone has the most demand 

select top 1 PU_Zone ,count(*) as trip_count
from cleaned_NYCtaxi
group by PU_Zone
order by trip_count desc


---For each pickup zone, how many rides started there, and how many rides ended there

select PU_Zone,
       count(*) as pickups,
       (select  count(*) from cleaned_NYCtaxi where DO_Zone = PU.PU_Zone) as dropoffs
from cleaned_NYCtaxi as PU
group by  PU_Zone
order by pickups desc

--- what is the peak hour

select top 1 pickup_hour,count(*) as tot_trips from cleaned_NYCtaxi
group by pickup_hour
order by tot_trips desc 

--demand of taxis in each days of the week

select datename(weekday, tpep_pickup_datetime) as day_of_week, count(*) as trip_count
from cleaned_NYCtaxi
group by datename(weekday, tpep_pickup_datetime)
order by day_of_week desc

-- daytime and nighttime taxi demands
select case when pickup_hour between 6 and 17 
   then 'daytime'else 'nighttime' 
     end as time_period, count(*) as taxi_count
    from cleaned_NYCtaxi
group by case when pickup_hour between 6 and 17
             then 'daytime' else 'nighttime' end
  order by  taxi_count asc

--  Revenue by Pickup Zone

select PU_Zone , sum(total_amount) as tot_amount
 from cleaned_NYCtaxi 
  group by PU_Zone
  order by tot_amount desc

-- average fare of these pickup_zones

select PU_Zone , avg(total_amount) as tot_amount
 from cleaned_NYCtaxi 
  group by PU_Zone
  order by tot_amount desc

-- revenue by each pu borough
 
 select PU_Borough ,sum(total_amount) as tot_amount
  from cleaned_NYCtaxi 
  group by PU_Borough
  order by tot_amount desc


--  top 10 zone pairs  that made more profit

select top 10 PU_Zone, DO_Zone, sum(total_amount) as total_revenue
from cleaned_NYCtaxi
group by PU_Zone, DO_Zone
order by total_revenue desc

--  avg tips by pu zone

select  PU_Zone, avg(tip_amount) as avg_tip
from cleaned_NYCtaxi
group by PU_Zone
order by avg_tip desc

--categorising  trip distance


select case when trip_distance < 2 then 'short'
         when trip_distance between 2 and 10 then 'medium'
         else 'long'
end as trip_category,
       count(*) as trip_count
from cleaned_NYCtaxi
group by case when trip_distance < 2 then 'short'
           when trip_distance between 2 and 10 then 'medium'
           else 'long'
end

--avg trip distance by zone

select top 10 PU_Zone, avg(trip_distance) as avg_distance
from cleaned_NYCtaxi
group by PU_Zone
order by  avg_distance desc


-- avg trip duration by zones

select PU_Zone, avg(trip_duration_hours) as avg_hours,
                avg(trip_duration_minutes) as avg_mins
 from cleaned_NYCtaxi 
 group by PU_Zone 
 order by avg_hours desc


 --avg fare per mile of each pu_zone
select  PU_Zone,
       avg(total_amount / trip_distance) as avg_fare_per_mile
from cleaned_NYCtaxi
group by PU_Zone
order by avg_fare_per_mile desc



select * from cleaned_NYCtaxi
