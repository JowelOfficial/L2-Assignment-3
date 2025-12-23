
select bookings.*, name, vehicle_name from bookings
join users on bookings.user_id = users.user_id
join vehicles on bookings.vehicle_id = vehicles.vehicle_id;




select *
from vehicles 
where not exists (
    select *
    from bookings 
    where bookings.vehicle_id = vehicles.vehicle_id
);



select *
from vehicles
where vehicle_type = 'car'
and status = 'available';



select 
  vehicle_id,
  count(*) as total_bookings
from bookings
group by vehicle_id
having count(*) > 2;


  