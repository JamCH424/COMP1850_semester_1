-- W1
SELECT m.membership, COUNT(*), ROUND(SUM(t.cost), 2) FROM trips t JOIN members m ON t.member_id = m.member_id group by m.membership ORDER BY COUNT(*) DESC;

-- W2
SELECT m.first_name, m.last_name, COUNT(*) FROM members m JOIN trips t ON t.member_id = m.member_id GROUP BY m.member_id HAVING COUNT(*) > 10 ORDER BY COUNT(*) DESC, m.last_name;

-- W3
SELECT t.trip_id, m.last_name, s.name, t.duration_mins FROM trips t JOIN members m ON m.member_id = t.member_id JOIN stations s ON s.station_id = t.start_station WHERE t.duration_mins >60 ORDER BY t.duration_mins DESC;

-- W4
SELECT s.name, COUNT(*) FROM trips t JOIN stations s ON t.start_station = s.station_id WHERE t.start_time >= '2026-11-01' AND t.start_time < '2026-12-01' GROUP BY s.station_id, s.name HAVING COUNT(*) > 5 ORDER BY COUNT(*) DESC, s.name ASC;

-- W5
SELECT m.last_name, ROUND(SUM(t.cost),2 ) FROM members m JOIN trips t ON t.member_id = m.member_id JOIN bikes b ON b.bike_id = t.bike_id WHERE b.bike_type = 'electric' GROUP BY m.member_id HAVING ROUND(SUM(t.cost),2 ) >= 50 ORDER BY ROUND(SUM(t.cost),2 ) DESC;