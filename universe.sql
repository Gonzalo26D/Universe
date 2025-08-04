
-- Crear base de datos
-- (esto se omite en el .sql que se sube, ya que pg_dump incluirá DROP/CREATE DATABASE)

-- Tabla: galaxy
CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  galaxy_shape VARCHAR(50) NOT NULL,
  redshift_z NUMERIC,
  description TEXT,
  has_supermassive_blackhole BOOLEAN NOT NULL
);

-- Tabla: star
CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  spectral_type VARCHAR(5),
  mass_solar NUMERIC NOT NULL,
  has_known_planets BOOLEAN NOT NULL,
  galaxy_id INT REFERENCES galaxy(galaxy_id)
);

-- Tabla: planet
CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  planet_type VARCHAR(50),
  mass_earth NUMERIC NOT NULL,
  is_habitable BOOLEAN NOT NULL,
  star_id INT REFERENCES star(star_id)
);

-- Tabla: moon
CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  diameter_km INT NOT NULL,
  has_atmosphere BOOLEAN NOT NULL,
  description TEXT,
  planet_id INT REFERENCES planet(planet_id)
);

-- Tabla adicional: asteroid
CREATE TABLE asteroid (
  asteroid_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  age_millions INT NOT NULL,
  discovered BOOLEAN NOT NULL
);

-- Insertar datos en galaxy
INSERT INTO galaxy (name, galaxy_shape, redshift_z, description, has_supermassive_blackhole) VALUES
('Milky Way', 'Barred Spiral', 0.0, 'Our home galaxy.', true),
('Andromeda', 'Spiral', 0.001, 'Nearest large galaxy.', true),
('Triangulum', 'Spiral', 0.0027, 'Member of the local group.', false),
('Messier 81', 'Spiral', 0.0001, 'Located in Ursa Major.', true),
('Whirlpool', 'Spiral', 0.002, 'Interacting galaxy pair.', true),
('Sombrero', 'Elliptical', 0.0034, 'Bright nucleus and dust lane.', true);

-- Insertar datos en star
INSERT INTO star (name, spectral_type, mass_solar, has_known_planets, galaxy_id) VALUES
('Sun', 'G2V', 1.0, true, 1),
('Proxima Centauri', 'M5', 0.12, true, 1),
('Sirius', 'A1', 2.02, false, 1),
('Vega', 'A0', 2.1, false, 1),
('Betelgeuse', 'M2', 20.0, false, 1),
('Rigel', 'B8', 21.0, false, 2);

-- Insertar datos en planet
INSERT INTO planet (name, planet_type, mass_earth, is_habitable, star_id) VALUES
('Earth', 'Terrestrial', 1.0, true, 1),
('Mars', 'Terrestrial', 0.11, false, 1),
('Jupiter', 'Gas Giant', 317.8, false, 1),
('Proxima b', 'Terrestrial', 1.3, maybe, 2),
('Vega I', 'Gas Giant', 300.0, false, 4),
('Sirius b', 'Terrestrial', 0.9, false, 3),
('Rigel I', 'Gas Giant', 500.0, false, 6),
('Rigel II', 'Ice Giant', 200.0, false, 6),
('Betel I', 'Gas Giant', 250.0, false, 5),
('Betel II', 'Terrestrial', 1.1, false, 5),
('Vega II', 'Ice Giant', 210.0, false, 4),
('Mars II', 'Terrestrial', 0.08, false, 1);

-- Insertar datos en moon
INSERT INTO moon (name, diameter_km, has_atmosphere, description, planet_id) VALUES
('Moon', 3474, false, 'Earth's natural satellite.', 1),
('Phobos', 22, false, 'Moon of Mars.', 2),
('Deimos', 12, false, 'Another moon of Mars.', 2),
('Europa', 3121, true, 'Icy moon of Jupiter.', 3),
('Ganymede', 5268, true, 'Largest moon in solar system.', 3),
('Callisto', 4820, false, 'Heavily cratered moon.', 3),
('Io', 3643, true, 'Volcanically active.', 3),
('Prox b I', 1000, false, 'Fictional moon.', 4),
('Sirius b I', 1200, false, 'Fictional moon.', 6),
('Rigel I A', 500, false, 'Moon of Rigel I.', 7),
('Rigel I B', 550, false, 'Second moon of Rigel I.', 7),
('Rigel II A', 400, false, 'Moon of Rigel II.', 8),
('Betel I A', 480, false, 'Moon of Betel I.', 9),
('Betel I B', 470, false, 'Moon of Betel I.', 9),
('Betel II A', 300, false, 'Moon of Betel II.', 10),
('Vega I A', 390, false, 'Moon of Vega I.', 5),
('Vega II A', 385, false, 'Moon of Vega II.', 11),
('Mars II A', 100, false, 'Moon of Mars II.', 12),
('Mars II B', 110, false, 'Another moon of Mars II.', 12),
('Mars II C', 105, false, 'Third moon of Mars II.', 12);

-- Insertar datos en asteroid
INSERT INTO asteroid (name, age_millions, discovered) VALUES
('Ceres', 4500, true),
('Vesta', 4500, true),
('Pallas', 4500, true);
