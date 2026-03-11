--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(70) NOT NULL,
    description text,
    distance_in_length integer,
    lifespan_in_years integer,
    is_dangerous boolean NOT NULL
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(70) NOT NULL,
    description text,
    galaxy_type character varying(50),
    has_life boolean NOT NULL,
    distance_from_earth_in_millions numeric(6,2),
    age_in_millions_of_years integer,
    distance_from_years_in_millions integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(70) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth_in_millions integer,
    is_spherical boolean NOT NULL,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(70) NOT NULL,
    planet_type character varying(50),
    has_life boolean NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth_in_millions integer,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(70) NOT NULL,
    description text,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    temp_in_degrees integer,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Bennu', 'Carbon-rich near-Earth asteroid studied by the OSIRIS-REx mission', 7500, 5000, true);
INSERT INTO public.asteroid VALUES (2, 'Eros', 'One of the first asteroids ever orbited by a spacecraft', 2200, 4500, false);
INSERT INTO public.asteroid VALUES (3, 'Vesta', 'Second-largest asteroid in the asteroid belt with a differentiated interior', 3530, 4500, false);
INSERT INTO public.asteroid VALUES (4, 'Apophis', 'Near-Earth asteroid that will pass close to Earth in 2029', 3100, 4500, true);
INSERT INTO public.asteroid VALUES (5, 'Pallas', 'Large asteroid with a highly inclined orbit in the asteroid belt', 4140, 4500, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Galaxy containing our solar system', 'Spiral', true, 2.50, 13, 3);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest large galaxy to the Milky Way', 'Spiral', false, 3.20, 10, 4);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third largest galaxy in the local group', 'Spiral', false, 4.75, 8, 2);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Bright galaxy with a large central bulge', 'Elliptical', false, 5.60, 12, 5);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Famous interacting spiral galaxy', 'Spiral', false, 6.40, 9, 3);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 'Ring galaxy formed by collision', 'Ring', false, 7.10, 7, 4);
INSERT INTO public.galaxy VALUES (7, 'Large Magellanic Cloud', 'Satellite galaxy of the Milky Way', 'Irregular', false, 8.35, 6, 2);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 4, 1, true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 3, 2, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 3, 2, false, 4);
INSERT INTO public.moon VALUES (4, 'Venara Moon', 4, 3, true, 2);
INSERT INTO public.moon VALUES (5, 'Prox Moon A', 2, 4, true, 5);
INSERT INTO public.moon VALUES (6, 'Prox Moon B', 2, 5, false, 5);
INSERT INTO public.moon VALUES (7, 'Sirius Moon 1', 5, 6, true, 6);
INSERT INTO public.moon VALUES (8, 'Sirius Moon 2', 5, 7, true, 6);
INSERT INTO public.moon VALUES (9, 'Andora I', 3, 6, true, 7);
INSERT INTO public.moon VALUES (10, 'Andora II', 3, 7, false, 7);
INSERT INTO public.moon VALUES (11, 'Trios Alpha', 4, 8, true, 8);
INSERT INTO public.moon VALUES (12, 'Trios Beta', 4, 8, true, 8);
INSERT INTO public.moon VALUES (13, 'Sombria One', 2, 9, false, 9);
INSERT INTO public.moon VALUES (14, 'Wheelon Major', 2, 9, true, 10);
INSERT INTO public.moon VALUES (15, 'Wheelon Minor', 2, 10, false, 10);
INSERT INTO public.moon VALUES (16, 'Lunex I', 3, 4, true, 11);
INSERT INTO public.moon VALUES (17, 'Lunex II', 3, 4, false, 11);
INSERT INTO public.moon VALUES (18, 'Nova Moon A', 4, 6, true, 12);
INSERT INTO public.moon VALUES (19, 'Nova Moon B', 4, 7, true, 12);
INSERT INTO public.moon VALUES (20, 'Nova Moon C', 4, 7, false, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Rocky', false, 4, 2, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Rocky', false, 5, 3, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Terrestrial', true, 5, 1, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Rocky', false, 4, 2, 1);
INSERT INTO public.planet VALUES (5, 'Proxima b', 'Terrestrial', false, 3, 4, 2);
INSERT INTO public.planet VALUES (6, 'Sirius One', 'Gas Giant', false, 6, 5, 3);
INSERT INTO public.planet VALUES (7, 'Andora', 'Terrestrial', false, 4, 6, 4);
INSERT INTO public.planet VALUES (8, 'Trios', 'Ice Giant', false, 5, 7, 5);
INSERT INTO public.planet VALUES (9, 'Sombria', 'Rocky', false, 3, 8, 6);
INSERT INTO public.planet VALUES (10, 'Wheelon', 'Gas Giant', false, 2, 9, 7);
INSERT INTO public.planet VALUES (11, 'Lunex', 'Terrestrial', false, 4, 3, 2);
INSERT INTO public.planet VALUES (12, 'Nova Prime', 'Rocky', false, 5, 6, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Star at the center of our solar system', true, 5, 6, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Small red dwarf star close to the Sun', true, 4, 3, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 'Brightest star visible from Earth night sky', true, 3, 9, 1);
INSERT INTO public.star VALUES (4, 'Alpha Andromedae', 'Bright star in the Andromeda galaxy region', true, 6, 7, 2);
INSERT INTO public.star VALUES (5, 'Triangulum Star A', 'Main sequence star in Triangulum galaxy', true, 4, 5, 3);
INSERT INTO public.star VALUES (6, 'Sombrero Core Star', 'Central star cluster of Sombrero galaxy', true, 7, 6, 4);
INSERT INTO public.star VALUES (7, 'Cartwheel Star One', 'Young star formed after galaxy collision', true, 2, 4, 6);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_nam_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_nam_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--
