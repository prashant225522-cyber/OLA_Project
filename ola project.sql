SELECT * FROM ola.bookings;
#1. retrive all successfuk booking :
USE ola;
create view Successful_Bookings AS
 select * from ola.bookings
 where Booking_Status = 'Success' ;
 
select * from Successful_Bookings;

#2. FIND the average ride distance for  each  vehicle type:

create view Vehicle_Type_AVG AS
select Vehicle_Type, AVG(Ride_Distance)as avg_distance
from ola.bookings GROUP BY Vehicle_Type;

select * from Vehicle_Type_AVG;

#3 . get the total nummber of canceled rides by customer;

create view canceled_rides AS
select count(*) from ola.bookings
where Booking_Status = 'Canceled by Customer';

select * from canceled_rides;

#4. List the top 5 customer who booked the highest number of rides:
 select * from top_5_customer;


CREATE view top_5_customer AS

select Customer_ID, COUNT(Booking_ID) AS total_ride
from ola.bookings
group by Customer_ID
ORDER BY total_ride DESC LIMIT 5;

#5. GET the number of rides canceled by drivers due to personal and car-related issue:
select * from canceled_RIDES_ps;

create view canceled_RIDES_ps AS
select count(*) from ola.bookings
where Canceled_Rides_by_Customer = 'personal & car related issue';

#6. find the maximum and mini driver rating for Prime sedan bookings:
select * from MAX_MIN_rtn;

create view MAX_MIN_rtn AS
select MAX(Driver_Ratings) as max_rating ,
MIN(Driver_Ratings) AS min_rating 
from bookings where Vehicle_Type= 'Prime Sedan';

select * from MAX_MIN_rtn;

#7. Retrive all rides where payment was made using UPI:
      
      select * from payment_upi ;
create view payment_upi AS
select * from bookings
where Payment_Method = 'UPI';

select * from payment_upi ;

#8.  find the average customer rating per vehcle type;
select * from rating_per_vcl ;

create view rating_per_vcl AS

select Vehicle_Type, AVG(Customer_Rating) as avg_rating_ctmr
from bookings 
group by Vehicle_Type;

select * from rating_per_vcl ;

#9. calculate the total  bookinng value of rides commpleted successfully:

select * from SUM_sucssf_trtn ;

create view SUM_sucssf_trtn AS

select sum(Booking_Value) as total_successful_trat
from bookings 
WHERE Booking_Status= 'Success';

#10. List all incomplete rides along with the reason 
 select * from inct_ride_ren ;
 
create view inct_ride_ren AS

select Booking_ID, Incomplete_Rides_Reason
from bookings 
where Incomplete_Rides= 'Yes';

 select * from inct_ride_ren ;

