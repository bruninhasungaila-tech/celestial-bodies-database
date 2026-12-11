CREATE DATABASE universe;

\c universe

CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  type VARCHAR(50) NOT NULL,
  age_in_millions_of_years INT NOT NULL,
  distance_from_earth NUMERIC NOT NULL,
  description TEXT
);

CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
  type VARCHAR(50) NOT NULL,
  temperature INT NOT NULL,
  is_spherical BOOLEAN NOT NULL,
  description TEXT
);

CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  star_id INT NOT NULL REFERENCES star(star_id),
  type VARCHAR(50) NOT NULL,
  has_life BOOLEAN NOT NULL,
  distance_from_star NUMERIC NOT NULL,
  number_of_moons INT NOT NULL,
  description TEXT
);

CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  planet_id INT NOT NULL REFERENCES planet(planet_id),
  is_spherical BOOLEAN NOT NULL,
  diameter_km INT NOT NULL,
  description TEXT
);

CREATE TABLE asteroid (
  asteroid_id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  planet_id INT REFERENCES planet(planet_id),
  type VARCHAR(50) NOT NULL,
  diameter_km INT NOT NULL,
  description TEXT
);

INSERT INTO galaxy (name, type, age_in_millions_of_years, distance_from_earth, description) VALUES
('Milky Way', 'Spiral', 13600, 0, 'Our home galaxy'),
('Andromeda', 'Spiral', 10000, 2.5, 'Nearest large spiral galaxy'),
('Triangulum', 'Spiral', 10000, 3.0, 'Third largest galaxy in the Local Group'),
('Whirlpool', 'Spiral', 8000, 23.0, 'Grand design spiral galaxy'),
('Sombrero', 'Spiral', 13000, 29.0, 'Galaxy with a bright nucleus and large halo'),
('Pinwheel', 'Spiral', 7000, 21.0, 'Face-on spiral galaxy');

INSERT INTO star (name, galaxy_id, type, temperature, is_spherical, description) VALUES
('Sun', 1, 'Main Sequence', 5778, true, 'The star at the center of our solar system'),
('Sirius', 1, 'Main Sequence', 9940, true, 'Brightest star in the night sky'),
('Betelgeuse', 1, 'Red Supergiant', 3600, true, 'Red supergiant in Orion'),
('Rigel', 1, 'Blue Supergiant', 12100, true, 'Blue supergiant in Orion'),
('Vega', 1, 'Main Sequence', 9602, true, 'Bright star in Lyra'),
('Proxima Centauri', 1, 'Red Dwarf', 3042, true, 'Closest star to the Sun');

INSERT INTO planet (name, star_id, type, has_life, distance_from_star, number_of_moons, description) VALUES
('Mercury', 1, 'Terrestrial', false, 0.39, 0, 'Smallest planet in the solar system'),
('Venus', 1, 'Terrestrial', false, 0.72, 0, 'Hottest planet'),
('Earth', 1, 'Terrestrial', true, 1.00, 1, 'Our home planet'),
('Mars', 1, 'Terrestrial', false, 1.52, 2, 'The red planet'),
('Jupiter', 1, 'Gas Giant', false, 5.20, 95, 'Largest planet in the solar system'),
('Saturn', 1, 'Gas Giant', false, 9.58, 146, 'Famous for its rings'),
('Uranus', 1, 'Ice Giant', false, 19.18, 28, 'Rotates on its side'),
('Neptune', 1, 'Ice Giant', false, 30.07, 16, 'Farthest planet from the Sun'),
('Kepler-442b', 2, 'Terrestrial', false, 0.41, 0, 'Potentially habitable exoplanet'),
('Proxima Centauri b', 6, 'Terrestrial', false, 0.05, 0, 'Exoplanet in the habitable zone'),
('TRAPPIST-1e', 3, 'Terrestrial', false, 0.03, 0, 'Earth-sized exoplanet'),
('HD 40307 g', 4, 'Terrestrial', false, 0.60, 0, 'Super-Earth exoplanet'),
('Pluto', 1, 'Dwarf', false, 39.48, 5, 'Dwarf planet');

INSERT INTO moon (name, planet_id, is_spherical, diameter_km, description) VALUES
('Moon', 3, true, 3474, 'Earth natural satellite'),
('Titan', 5, true, 5150, 'Largest moon of Saturn'),
('Europa', 5, true, 3122, 'Icy moon of Jupiter'),
('Ganymede', 5, true, 5268, 'Largest moon in the solar system'),
('Callisto', 5, true, 4821, 'Most heavily cratered moon'),
('Io', 5, true, 3643, 'Most volcanically active moon'),
('Enceladus', 6, true, 504, 'Icy moon of Saturn with geysers'),
('Triton', 8, true, 2707, 'Largest moon of Neptune'),
('Phobos', 4, true, 22, 'Small moon of Mars'),
('Deimos', 4, true, 12, 'Smaller moon of Mars'),
('Charon', 13, true, 1212, 'Largest moon of Pluto'),
('Rhea', 6, true, 1527, 'Moon of Saturn'),
('Iapetus', 6, true, 1470, 'Moon of Saturn with two faces'),
('Dione', 6, true, 1123, 'Moon of Saturn'),
('Tethys', 6, true, 1062, 'Moon of Saturn'),
('Mimas', 6, true, 396, 'Small moon of Saturn'),
('Miranda', 7, true, 472, 'Moon of Uranus'),
('Ariel', 7, true, 1158, 'Moon of Uranus'),
('Umbriel', 7, true, 1169, 'Moon of Uranus'),
('Oberon', 7, true, 1523, 'Outermost moon of Uranus');

INSERT INTO asteroid (name, planet_id, type, diameter_km, description) VALUES
('Ceres', 4, 'Dwarf', 940, 'Largest object in the asteroid belt'),
('Vesta', 4, 'Asteroid', 525, 'Brightest asteroid'),
('Pallas', 5, 'Asteroid', 512, 'Large asteroid in the belt');
