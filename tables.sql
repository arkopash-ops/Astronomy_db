-- Astronomers
CREATE TABLE
    Astronomers (
        astronomer_id SERIAL PRIMARY KEY,
        name VARCHAR(100) NOT NULL,
        birth_year INT,
        nationality VARCHAR(100)
    );

-- Space Missions
CREATE TABLE
    Space_Missions (
        mission_id SERIAL PRIMARY KEY,
        mission_name VARCHAR(150) NOT NULL,
        launch_date DATE,
        agency VARCHAR(100)
    );

-- Object types (One-to-Many)
CREATE TABLE
    Object_Types (
        type_id SERIAL PRIMARY KEY,
        type_name VARCHAR(50) UNIQUE NOT NULL
    );

-- Celestial Objects
CREATE TABLE
    Celestial_Objects (
        object_id SERIAL PRIMARY KEY,
        object_name VARCHAR(150) NOT NULL,
        type_id INT,
        distance_ly NUMERIC,
        FOREIGN KEY (type_id) REFERENCES Object_Types (type_id)
    );

-- Roles (One-to-Many)
CREATE TABLE
    Roles (
        role_id SERIAL PRIMARY KEY,
        role_name VARCHAR(50) UNIQUE NOT NULL
    );

-- Astronomer-Missions (Many-to-Many)
CREATE TABLE
    Astronomer_Missions (
        astronomer_id INT,
        mission_id INT,
        role_id INT,
        PRIMARY KEY (astronomer_id, mission_id),
        FOREIGN KEY (astronomer_id) REFERENCES Astronomers (astronomer_id) ON DELETE CASCADE,
        FOREIGN KEY (mission_id) REFERENCES Space_Missions (mission_id) ON DELETE CASCADE,
        FOREIGN KEY (role_id) REFERENCES Roles (role_id) ON DELETE SET NULL
    );

-- Mission-Celestial Objects (Many-to-Many)
CREATE TABLE
    Mission_CelestialObjects (
        mission_id INT,
        object_id INT,
        observation_notes TEXT,
        PRIMARY KEY (mission_id, object_id),
        FOREIGN KEY (mission_id) REFERENCES Space_Missions (mission_id) ON DELETE CASCADE,
        FOREIGN KEY (object_id) REFERENCES Celestial_Objects (object_id) ON DELETE CASCADE
    );

-- Telescope Enum
CREATE TYPE telescope_type_enum AS ENUM ('space-based', 'ground-based');

-- Telescopes
CREATE TABLE
    Telescopes (
        telescope_id SERIAL PRIMARY KEY,
        name VARCHAR(150) NOT NULL,
        location VARCHAR(150),
        type telescope_type_enum
    );

-- Observations
CREATE TABLE
    Observations (
        observation_id SERIAL PRIMARY KEY,
        telescope_id INT,
        object_id INT,
        astronomer_id INT,
        observation_date DATE,
        notes TEXT,
        FOREIGN KEY (telescope_id) REFERENCES Telescopes (telescope_id) ON DELETE SET NULL,
        FOREIGN KEY (object_id) REFERENCES Celestial_Objects (object_id) ON DELETE SET NULL,
        FOREIGN KEY (astronomer_id) REFERENCES Astronomers (astronomer_id) ON DELETE SET NULL
    );