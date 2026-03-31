-- Beginner Queries (Simple SELECTs and filters)
-- Select all astronomers
SELECT * 
FROM astronomers;


-- List all space missions launched by NASA
SELECT * 
FROM space_missions
WHERE agency='NASA';


-- List all celestial objects of type 'Star'
SELECT 
	co.object_name,
	co.distance_ly,
	ot.type_name
FROM celestial_objects co
JOIN object_types ot ON co.type_id = ot.Type_id
WHERE ot.type_name = 'Star';


-- List all observations of 'Proxima Centauri'
SELECT 
	o.observation_date,
	t.name AS telescope,
	a.name AS astronomer,
	o.notes
FROM Observations o
JOIN Celestial_Objects co ON o.object_id = co.object_id
JOIN Telescopes t ON o.telescope_id = t.telescope_id
JOIN Astronomers a ON o.astronomer_id = a.astronomer_id
WHERE co.object_name = 'Proxima Centauri';



-- Intermediate Queries (Aggregations, GROUP BY, JOINs)
-- Count of missions per agency
SELECT agency, COUNT(*) AS mission_count
FROM space_missions
GROUP BY agency
ORDER BY mission_count DESC;


-- List all missions along with the number of astronomers involved
SELECT 
	sm.mission_name,
	COUNT(am.astronomer_id) AS astronomer_count
FROM space_missions sm
LEFT JOIN astronomer_missions am ON sm.mission_id = am.mission_id
GROUP BY sm.mission_name;


-- Average distance of objects per type
SELECT
	ot.type_name,
	AVG(co.distance_ly) AS avg_distance_per_type
FROM celestial_objects co
JOIN object_types ot ON co.type_id = ot.type_id
GROUP BY ot.type_name;



-- Astronomers and the number of observations they have made
SELECT  
	a.name,
	COUNT(o.observation_id) AS observations_count
FROM astronomers a
LEFT JOIN observations o ON a.astronomer_id = o.astronomer_id
GROUP BY a.name
ORDER BY observations_count ASC;


-- Advanced Queries (Complex JOINs, Subqueries)
-- List all astronomers who participated in NASA missions
select 
    DISTINCT a.name, 
    sm.mission_name, 
    sm.agency
from astronomers a
JOIN astronomer_missions am ON a.astronomer_id = am.astronomer_id
JOIN space_missions sm ON am.mission_id = sm.mission_id
WHERE sm.agency = 'NASA';


-- Celestial objects observed by more than one telescope
select 
	co.object_name,
	COUNT(DISTINCT o.telescope_id) AS telescope_count
from observations o
JOIN celestial_objects co ON o.object_id = co.object_id
GROUP BY co.object_name
HAVING COUNT(DISTINCT o.telescope_id) > 1;



-- List missions observing objects within 1000 light-years
SELECT 
    DISTINCT sm.mission_name, 
    co.object_name, 
    co.distance_ly
FROM Space_Missions sm
JOIN Mission_CelestialObjects mc ON sm.mission_id = mc.mission_id
JOIN Celestial_Objects co ON mc.object_id = co.object_id
WHERE co.distance_ly <= 1000
ORDER BY co.distance_ly ASC;


-- Astronomers who observed objects in multiple types
SELECT 
    a.name, 
    COUNT(DISTINCT ot.type_name) AS types_observed
FROM Observations o
JOIN Astronomers a ON o.astronomer_id = a.astronomer_id
JOIN Celestial_Objects co ON o.object_id = co.object_id
JOIN Object_Types ot ON co.type_id = ot.type_id
GROUP BY a.name
HAVING COUNT(DISTINCT ot.type_name) > 2;



-- Expert Queries (CTEs, Window Functions, Analytics)
-- Top 3 astronomers by number of missions participated
-- Rank telescopes by number of observations made per astronomer
-- Objects observed both by space-based and ground-based telescopes
-- Most observed celestial objects along with their mission count
-- Observations timeline per astronomer