-- W1
SELECT members.membership AS 'Membership Type', COUNT(trips.trip_id) AS 'Number of Trips',ROUND(SUM(trips.cost), 2) AS 'Total Cost'
FROM members JOIN trips ON trips.member_id = members.member_id
GROUP BY membership
ORDER BY COUNT(trips.trip_id) DESC;

-- W2
SELECT members.first_name, members.last_name, COUNT(trips.trip_id) AS 'Number of Trips'
FROM members JOIN trips on members.member_id = trips.member_id
GROUP BY members.member_id
HAVING COUNT(trips.trip_id) > 10
ORDER BY COUNT(trips.trip_id) DESC, members.last_name ASC;

-- W3
SELECT trips.trip_id, members.last_name, stations.name, trips.duration_mins
FROM trips JOIN members ON trips.member_id = members.member_id JOIN stations on stations.station_id = trips.start_station
WHERE trips.duration_mins > 60
ORDER BY trips.duration_mins DESC;

-- W4
SELECT stations.name, COUNT(*)
FROM trips JOIN stations on stations.station_id = trips.start_station
WHERE trips.start_time LIKE '2026-11%'
GROUP BY stations.station_id
HAVING COUNT(trips.trip_id) > 5
ORDER BY COUNT(trips.trip_id) DESC, stations.name ASC;

-- W5
SELECT members.last_name, SUM(trips.cost)
FROM members JOIN trips ON members.member_id = trips.member_id JOIN bikes on bikes.bike_id = trips.bike_id
WHERE bikes.bike_type = 'electric'
GROUP BY members.member_id
HAVING SUM(trips.cost) > 50
ORDER BY SUM(trips.cost) DESC;
