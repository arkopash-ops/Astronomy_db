-- Astronomers
INSERT INTO
    Astronomers (name, birth_year, nationality)
VALUES
    ('Aarav Mehta', 1991, 'Indian'),
    ('Priya Sharma', 1989, 'Indian'),
    ('Rohit Kumar', 1992, 'Indian'),
    ('Emma Johnson', 1990, 'American'),
    ('Liam Smith', 1988, 'British'),
    ('Olivia Brown', 1991, 'Canadian'),
    ('Noah Wilson', 1990, 'Australian'),
    ('Sophia Martinez', 1992, 'Mexican'),
    ('Ethan Lee', 1989, 'South Korean'),
    ('Mia Garcia', 1991, 'Spanish'),
    ('Carlos Vega', 1987, 'Mexican');


-- Space Missions
INSERT INTO
    Space_Missions (mission_name, launch_date, agency)
VALUES
    ('Stellar Surveyor', '2015-03-12', 'ISRO'),
    ('Cosmic Observer', '2016-07-21', 'ISRO'),
    ('Galaxy Mapper', '2017-11-05', 'ISRO'),
    ('Exoplanet Explorer', '2014-09-18', 'NASA'),
    ('Lunar Recon', '2013-02-10', 'ESA'),
    ('Aurora Hunter', '2015-06-30', 'CSA'),
    ('Southern Sky Survey', '2014-12-22', 'ASC'),
    ('Asteroid Tracker', '2016-04-14', 'CONAE'),
    ('Deep Space Monitor', '2015-08-19', 'KARI'),
    ('Solar Sentinel', '2017-01-09', 'ESA'),
    ('Event Horizon Explorer', '2018-05-14', 'NASA');


-- Object types (One-to-Many)
INSERT INTO
    Object_Types (type_name)
VALUES
    ('Star'),
    ('Satellite'),
    ('Planet'),
    ('Galaxy'),
    ('Nebula'),
    ('Black Hole'),
    ('Asteroid'),
    ('Comet');


-- Celestial Objects
INSERT INTO
    Celestial_Objects (object_name, type_id, distance_ly)
VALUES
    ('Proxima Centauri', 1, 4.24),
    ('Kepler-452b', 3, 1400),
    ('Andromeda Galaxy', 4, 2537000),
    ('Orion Nebula', 5, 1344),
    ('Cygnus X-1', 6, 6070),
    ('Moon', 2, 0.00000257),
    ('Aurora Borealis Region', 5, 0.00001),
    ('Large Magellanic Cloud', 4, 163000),
    ('Vesta', 7, 0.00000384),
    ('Barnard''s Star', 1, 5.96),
    ('Sun', 1, 0);


-- Roles (One-to-Many)
INSERT INTO
    Roles (role_name)
VALUES
    ('Astronomer'),
    ('Astrophysicist'),
    ('Cosmologist'),
    ('Planetary Scientist'),
    ('Astrobiologist'),
    ('Observatory Technician');


-- Astronomer-Missions (Many-to-Many)
INSERT INTO
    Astronomer_Missions (astronomer_id, mission_id, role_id)
VALUES
    -- Aarav Mehta (1) participates in multiple missions
    (1, 1, 1),
    -- Stellar Surveyor as Astronomer
    (1, 2, 2),
    -- Cosmic Observer as Astrophysicist
    (1, 4, 3),
    -- Exoplanet Explorer as Cosmologist
    -- Priya Sharma (2) participates in multiple missions
    (2, 1, 2),
    -- Stellar Surveyor as Astrophysicist
    (2, 3, 4),
    -- Galaxy Mapper as Planetary Scientist
    (2, 5, 6),
    -- Lunar Recon as Observatory Technician
    -- Rohit Kumar (3)
    (3, 2, 1),
    -- Cosmic Observer as Astronomer
    (3, 3, 2),
    -- Galaxy Mapper as Astrophysicist
    (3, 6, 5),
    -- Aurora Hunter as Astrobiologist
    -- Emma Johnson (4)
    (4, 4, 3),
    -- Exoplanet Explorer as Cosmologist
    (4, 10, 3),
    -- Solar Sentinel as Cosmologist
    (4, 11, 1),
    -- Event Horizon Explorer as Astronomer
    -- Liam Smith (5)
    (5, 5, 6),
    -- Lunar Recon as Observatory Technician
    (5, 7, 1),
    -- Southern Sky Survey as Astronomer
    -- Olivia Brown (6)
    (6, 6, 5),
    -- Aurora Hunter as Astrobiologist
    (6, 8, 1),
    -- Asteroid Tracker as Astronomer
    -- Noah Wilson (7)
    (7, 7, 1),
    -- Southern Sky Survey as Astronomer
    (7, 9, 2),
    -- Deep Space Monitor as Astrophysicist
    -- Sophia Martinez (8)
    (8, 8, 4),
    -- Asteroid Tracker as Planetary Scientist
    (8, 4, 3),
    -- Exoplanet Explorer as Cosmologist
    -- Ethan Lee (9)
    (9, 9, 2),
    -- Deep Space Monitor as Astrophysicist
    (9, 10, 5),
    -- Solar Sentinel as Astrobiologist
    -- Mia Garcia (10)
    (10, 10, 3),
    -- Solar Sentinel as Cosmologist
    (10, 11, 1),
    -- Event Horizon Explorer as Astronomer
    (10, 1, 4),
    -- Stellar Surveyor as Planetary Scientist
    -- Carlos Vega (11)
    (11, 8, 1),
    -- Asteroid Tracker as Astronomer
    (11, 3, 2); -- Galaxy Mapper as Astrophysicist


-- Mission-Celestial Objects (Many-to-Many)
INSERT INTO
    Mission_CelestialObjects (mission_id, object_id, observation_notes)
VALUES
    -- Stellar Surveyor (1)
    (1, 1, 'Observed Proxima Centauri for stellar composition.'),
    (1, 11, 'Studied the Sun for solar activity.'),
    (1, 2, 'Kepler-452b light curve analysis.'),
    -- Cosmic Observer (2)
    (2, 2, 'Monitored exoplanet Kepler-452b transit.'),
    (2, 1, 'Follow-up observations of Proxima Centauri.'),
    -- Galaxy Mapper (3)
    (3, 3, 'Mapped Andromeda Galaxy structure.'),
    (3, 8, 'Surveyed Large Magellanic Cloud.'),
    (3, 4, 'Captured Orion Nebula spectra.'),
    -- Exoplanet Explorer (4)
    (4, 2, 'Detailed study of Kepler-452b atmosphere.'),
    (4, 6, 'Aurora Borealis observations for planetary comparisons.'),
    (4, 5, 'Cygnus X-1 X-ray monitoring.'),
    -- Lunar Recon (5)
    (5, 6, 'High-resolution imaging of the Moon.'),
    (5, 7, 'Aurora Borealis region imaging.'),
    -- Aurora Hunter (6)
    (6, 7, 'Detailed aurora observation in northern hemisphere.'),
    (6, 9, 'Tracked Vesta asteroid flyby.'),
    -- Southern Sky Survey (7)
    (7, 3, 'Large-scale imaging of Andromeda Galaxy.'),
    (7, 8, 'Surveyed Large Magellanic Cloud.'),
    -- Asteroid Tracker (8)
    (8, 9, 'Tracked Vesta asteroid orbit.'),
    (8, 10, 'Observed Barnard''s Star for potential exoplanets.'),
    -- Deep Space Monitor (9)
    (9, 1, 'Proxima Centauri brightness monitoring.'),
    (9, 5, 'Cygnus X-1 black hole X-ray analysis.'),
    -- Solar Sentinel (10)
    (10, 11, 'Sun observation for solar flares.'),
    (10, 6, 'Aurora Borealis monitoring from space.'),
    (10, 2, 'Exoplanet Kepler-452b transit check.'),
    -- Event Horizon Explorer (11)
    (11, 5,'Studied Cygnus X-1 black hole event horizon.'),
    (11, 3,'Captured high-resolution Andromeda Galaxy imagery.');

-- Telescope Enum
INSERT INTO
    Telescopes (name, location, type)
VALUES
    ('Hubble Space Telescope', 'Low Earth Orbit', 'space-based'),
    ('James Webb Space Telescope', 'L2 Orbit', 'space-based'),
    ('Very Large Telescope', 'Cerro Paranal, Chile', 'ground-based'),
    ('Arecibo Observatory', 'Arecibo, Puerto Rico', 'ground-based'),
    ('Keck Observatory', 'Mauna Kea, Hawaii, USA', 'ground-based'),
    ('ALMA', 'Atacama Desert, Chile', 'ground-based'),
    ('Chandra X-ray Observatory', 'Low Earth Orbit', 'space-based'),
    ('VLT Survey Telescope', 'Cerro Paranal, Chile', 'ground-based'),
    ('Subaru Telescope', 'Mauna Kea, Hawaii, USA', 'ground-based'),
    ('SOHO', 'L1 Orbit', 'space-based');

-- Observations
INSERT INTO
    Observations (telescope_id, object_id, astronomer_id, observation_date, notes)
VALUES
    -- Observations of Proxima Centauri
    (1, 1, 1, '2015-03-15', 'Observed Proxima Centauri for stellar composition.'),    -- Hubble, Aarav Mehta
    (3, 1, 2, '2015-03-20', 'Ground-based follow-up on Proxima Centauri light variations.'),    -- Very Large Telescope, Priya Sharma
    -- Observations of Kepler-452b
    (2, 2, 1, '2016-07-25', 'Transit observations of Kepler-452b.'),    -- James Webb, Aarav Mehta
    (5, 2, 3, '2017-11-10', 'Photometric measurements of Kepler-452b.'),    -- Keck, Rohit Kumar
    -- Observations of Andromeda Galaxy
    (3, 3, 5, '2014-12-25', 'Imaging Andromeda Galaxy for structure analysis.'),    -- Very Large Telescope, Liam Smith
    (5, 3, 3, '2017-01-05', 'Surveyed Andromeda Galaxy stars.'),    -- Keck, Rohit Kumar
    -- Observations of Orion Nebula
    (9, 4, 4, '2014-09-20', 'Captured spectra of Orion Nebula.'),   -- Subaru Telescope, Emma Johnson
    -- Observations of Cygnus X-1
    (1, 5, 4, '2015-08-20', 'X-ray monitoring of Cygnus X-1.'),    -- Hubble, Emma Johnson
    (7, 5, 9, '2016-04-18', 'Analyzed X-ray emissions from Cygnus X-1.'),   -- VLT Survey Telescope, Ethan Lee
    -- Observations of the Moon
    (3, 6, 5, '2013-02-15', 'High-resolution lunar imaging.'),    -- Very Large Telescope, Liam Smith
    -- Observations of Aurora Borealis Region
    (1, 7, 6, '2015-06-30', 'Space-based observation of aurora patterns.'),    -- Hubble, Olivia Brown
    (9, 7, 3, '2015-07-05', 'Ground-based aurora monitoring.'),    -- Subaru Telescope, Rohit Kumar
    -- Observations of Large Magellanic Cloud
    (3, 8, 5, '2014-12-23', 'Surveyed LMC stellar populations.'),    -- Very Large Telescope, Liam Smith
    -- Observations of Vesta
    (5, 9, 6, '2016-04-15', 'Tracked Vesta asteroid orbit.'),    -- Keck, Olivia Brown
    -- Observations of Barnard's Star
    (7, 10, 11, '2016-12-10', 'Photometric study of Barnard''s Star.' ),    -- VLT Survey Telescope, Carlos Vega
    -- Observations of the Sun
    (2, 11, 4, '2017-01-10', 'Monitored solar activity.'),    -- James Webb, Emma Johnson
    (1, 11, 10, '2015-03-16', 'Solar flare observation.'),    -- Hubble, Mia Garcia
    (9, 11, 4, '2017-01-15', 'Sun monitoring from ground-based telescope.' ); -- Subaru Telescope, Emma Johnson
