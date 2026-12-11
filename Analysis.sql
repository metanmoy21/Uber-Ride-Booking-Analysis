create database uber;
USE uber;
select * from sam;

set sql_safe_updates=0;

UPDATE sam
SET driver_ratings = (
    SELECT avg_rating
    FROM (
        SELECT round(AVG(driver_ratings),1) AS avg_rating
        FROM sam
        
    ) AS dr
)
WHERE booking_status = 'Incomplete';

UPDATE sam
SET customer_rating = (
    SELECT avg_rating
    FROM (
        SELECT round(AVG(customer_rating),1) AS avg_rating
        FROM sam
        
    ) AS dr
)
WHERE booking_status = 'Incomplete';

--  Does booking status have any relationship with driver ratings?
select booking_status, round(avg(driver_ratings),1) as Rating 
from sam group by booking_status;

-- or
SELECT
    booking_status,
    COUNT(*) AS total_bookings,
    COUNT(driver_ratings) AS rated_bookings,
    ROUND(AVG(driver_ratings), 2) AS avg_driver_rating
FROM sam
GROUP BY booking_status
ORDER BY avg_driver_rating DESC;

--  What is the overall average driver rating?
select round(avg(driver_ratings),1) as Driver from sam; 

--  What is the overall average customer rating?
select round(avg(customer_rating),1) as Customer from sam; 

--  What percentage of bookings have driver ratings above 4?
select round(100 * sum(case when driver_ratings>4 then 1 else 0 end)/count(*),1) as hi 
from sam; 

--  What percentage of bookings have customer ratings below 3?
SELECT ROUND(100 * SUM(CASE WHEN customer_rating < 3 THEN 1 ELSE 0 END) / COUNT(*),1) AS hello
FROM sam;

select customer_rating from sam where customer_rating < 3;

--  Compare the average ratings of Incomplete bookings with other booking statuses.
SELECT
    booking_status,
    COUNT(*) AS total_bookings,
    COUNT(driver_ratings) AS rated_bookings,
    ROUND(AVG(driver_ratings), 2) AS avg_driver_rating
FROM sam
GROUP BY booking_status
ORDER BY avg_driver_rating DESC;
