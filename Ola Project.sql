SHOW VARIABLES LIKE 'secure_file_priv';
use ola;
select count(*) from bookings;

-- 1. Retrieve all successful bookings:
Create view Successful_Bookings As
select * from bookings 
where Booking_Status = 'Success';
Select * from Successful_Bookings;

-- 2. Find the average ride distance for each vehicle type:
Create view ride_distance as
select vehicle_type,avg(ride_distance) as Avg_Distance
from bookings
group by vehicle_type;
select * from ride_distance;

-- 3. Get the total number of cancelled rides by customers:
create view Cancelled_Rides_By_Customer as
select count(*) from bookings 
where Booking_Status="Canceled by Customer";
select * from Cancelled_Rides_By_Customer;

-- 4. List the top 5 customers who booked the highest number of rides:
create view top_5_customers as
select customer_ID, count(Booking_ID) as Total_rides 
from bookings
group by customer_Id
order by Total_rides DESC
limit 5;
select * from top_5_customers;

-- 5. Get the number of rides cancelled by drivers due to personal and car-related issues:
create view rides_cancelled_by_driver as
select count(*) from bookings
where Canceled_Rides_by_Driver = "Personal & Car related issue";
select * from rides_cancelled_by_driver;

-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
create view max_min_driver_rating as
select min(Driver_Ratings) as min_ratings,
max(Driver_Ratings) as max_ratings 
from bookings
where Vehicle_Type = "Prime Sedan";
select * from max_min_driver_rating;

-- 7. Retrieve all rides where payment was made using UPI:
create view UPI_Payments as
select * from bookings
where Payment_Method = "UPI";
select * from UPI_Payments;

-- 8. Find the average customer rating per vehicle type:
create view avg_customer_ratings as
select Vehicle_Type,round(avg(Customer_Rating)) as Avg_Customer_Rating
from bookings
Group by Vehicle_Type;
select * from avg_customer_ratings;

-- 9. Calculate the total booking value of rides completed successfully:
create view total_booking_value as
select sum(Booking_Value) as Booking_value
from bookings
where Booking_Status = "Success";
select * from total_booking_value;

-- 10. List all incomplete rides along with the reason:
create view Incomplete_Rides as
select Booking_Id,Incomplete_Rides_Reason
from bookings
where Incomplete_Rides="yes";
select * from Incomplete_Rides;