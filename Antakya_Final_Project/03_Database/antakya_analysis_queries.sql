-- GMT352 GIS Final Project | Berra Uludere
-- GIS-Based Emergency Transportation Network Management After Earthquakes
-- Database: antakya_emergency_db
-- All disaster conditions, incidents, vehicles and SIM facilities are simulated.
-- Distances are in EPSG:32637. Run each SELECT separately in pgAdmin.

-- Query 1: Road condition analysis
SELECT road_status, COUNT(*) AS road_count,
       ROUND((SUM(length_m) / 1000)::NUMERIC, 2) AS total_length_km
FROM road_segment
GROUP BY road_status
ORDER BY road_count DESC;

-- Query 2: Closed roads and damage reports
SELECT r.road_id, COALESCE(r.name, 'Unnamed Road') AS road_name,
       r.road_type, d.damage_level, r.road_status,
       ROUND(r.length_m::NUMERIC, 2) AS length_m
FROM road_segment r
JOIN damage_report d ON r.road_id = d.road_id
WHERE r.road_status = 'Closed'
ORDER BY r.length_m DESC;

-- Query 3: Nearest available hospital (straight-line distance, not driving distance)
SELECT i.incident_id, i.priority, h.name AS nearest_hospital,
       ROUND(ST_Distance(i.geom, h.geom)::NUMERIC, 2) AS distance_m
FROM incident i
CROSS JOIN LATERAL (
    SELECT name, geom
    FROM hospital
    WHERE service_status = 'Available'
    ORDER BY ST_Distance(i.geom, geom)
    LIMIT 1
) h
WHERE i.priority = 'High'
ORDER BY distance_m;

-- Query 4: Incidents within 100 m of closed road segments
SELECT i.incident_id, i.incident_type, i.priority,
       COUNT(r.road_id) AS nearby_closed_segments
FROM incident i
JOIN road_segment r ON ST_DWithin(i.geom, r.geom, 100)
WHERE r.road_status = 'Closed'
GROUP BY i.incident_id, i.incident_type, i.priority
ORDER BY nearby_closed_segments DESC;

-- Query 5: Emergency vehicle availability
SELECT s.station_id, s.name AS station_name,
       COUNT(v.vehicle_id) AS total_vehicles,
       COUNT(v.vehicle_id) FILTER (
           WHERE v.availability = 'Available'
       ) AS available_vehicles
FROM emergency_station s
LEFT JOIN emergency_vehicle v ON s.station_id = v.station_id
GROUP BY s.station_id, s.name
ORDER BY available_vehicles DESC;

-- Additional check: Synthetic data count (expected total: 237)
WITH synthetic_counts AS (
    SELECT 'Earthquake' AS entity, COUNT(*) AS total FROM earthquake
    UNION ALL
    SELECT 'Synthetic Hospitals', COUNT(*) FROM hospital WHERE data_source = 'Synthetic'
    UNION ALL
    SELECT 'Emergency Stations', COUNT(*) FROM emergency_station
    UNION ALL
    SELECT 'Emergency Vehicles', COUNT(*) FROM emergency_vehicle
    UNION ALL
    SELECT 'Incidents', COUNT(*) FROM incident
    UNION ALL
    SELECT 'Damage Reports', COUNT(*) FROM damage_report
)
SELECT * FROM synthetic_counts
UNION ALL
SELECT 'TOTAL', SUM(total) FROM synthetic_counts;

-- Additional query: Reference and what-if route comparison
SELECT r.route_id, r.route_status,
       ROUND(r.total_distance_m::NUMERIC, 2) AS distance_m,
       ROUND(r.estimated_time_min::NUMERIC, 4) AS time_min,
       COUNT(s.road_id) AS matched_segments
FROM route r
LEFT JOIN route_segment s ON r.route_id = s.route_id
GROUP BY r.route_id
ORDER BY r.route_id;
