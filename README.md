# L2-Assignment-3 Explaination 

## Query 1:  Retrieve booking information with customer name and vehicle name 

```sql
select bookings.*, name, vehicle_name from bookings
join users on bookings.user_id = users.user_id
join vehicles on bookings.vehicle_id = vehicles.vehicle_id;
```

 **Explanation:**

This query uses two INNER JOIN operations to combine data from the bookings, users, and vehicles tables. Since each booking is linked to a user and a vehicle through foreign keys, the join produces a complete booking record including the customer’s name, the vehicle name, booking dates, status, and total cost. This type of query is commonly used to generate booking reports or show complete rental details to administrators.






## Query 2: Find vehicles that have never been booked

```sql
select *
from vehicles 
where not exists (
    select *
    from bookings 
    where bookings.vehicle_id = vehicles.vehicle_id
);
```

**Explanation:**

This query uses a NOT EXISTS subquery to check for vehicles that do not appear in the bookings table. If no matching booking is found for a vehicle, that vehicle is returned in the result. 






## Query 3: Retrieve all available vehicles of a specific type

```sql
select *
from vehicles
where vehicle_type = 'car'
and status = 'available';
```
**Explanation:**

The purpose of this query is to filter the vehicles table to display only vehicles of a specific type that are currently available for rent.






## Query 4: Find vehicles with more than 2 bookings

```sql
select 
  vehicle_id,
  count(*) as total_bookings
from bookings
group by vehicle_id
having count(*) > 2;
```
**Explanation:**

This query is used to find vehicles that have been booked more than two times. It works by grouping all booking records based on vehicle_id using the GROUP BY clause.

