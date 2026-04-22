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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20) NOT NULL,
    type character varying(10),
    age_in_billions_of_years numeric,
    distance_in_million_ly integer NOT NULL,
    has_active_nucleus boolean,
    description text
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(25) NOT NULL,
    is_habitable boolean NOT NULL,
    has_water boolean,
    avg_temperature integer,
    star_id integer,
    planet_type_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet ALTER COLUMN planet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_planet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    planet_type_id integer NOT NULL,
    name character varying(30) NOT NULL,
    is_habitable boolean NOT NULL,
    can_have_moons boolean,
    avg_temperature integer,
    has_rings boolean
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet_type ALTER COLUMN planet_type_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_type_planet_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: satellite; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.satellite (
    satellite_id integer NOT NULL,
    name character varying(25) NOT NULL,
    distance_from_planet integer,
    is_spherical boolean,
    has_water_ice boolean NOT NULL,
    planet_id integer
);


ALTER TABLE public.satellite OWNER TO freecodecamp;

--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.satellite ALTER COLUMN satellite_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.satellite_satellite_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    type character varying(30) NOT NULL,
    mass_in_solar_units numeric,
    is_active boolean,
    galaxy_id integer,
    is_binary boolean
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 13.6, 0, false, 'Our home galaxy');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10.0, 2, false, 'Nearest large galaxy');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 11.0, 3, false, 'Third in Local Group');
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Spiral', 400.0, 23, true, 'Interacting galaxy');
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Elliptical', 13.0, 28, true, 'Bright nucleus galaxy');
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 'Irregular', 6.0, 500, false, 'Ring shaped galaxy');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (1, 'Mercury', false, false, 167, 1, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (2, 'Venus', false, false, 464, 1, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (3, 'Earth', true, true, 15, 1, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (4, 'Mars', false, false, -65, 1, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (5, 'Jupiter', false, false, -145, 1, 2);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (6, 'Saturn', false, false, -178, 1, 2);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (7, 'Uranus', false, false, -195, 1, 3);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (8, 'Neptune', false, false, -200, 1, 3);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (9, 'Kepler-22b', true, true, 22, 2, 4);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (10, 'Proxima b', true, false, -39, 4, 4);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (11, 'Proxima c', false, false, -233, 4, 3);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (12, 'Kepler-442b', true, true, -40, 5, 4);


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type OVERRIDING SYSTEM VALUE VALUES (1, 'Terrestrial', true, true, 50, false);
INSERT INTO public.planet_type OVERRIDING SYSTEM VALUE VALUES (2, 'Gas Giant', false, true, -145, true);
INSERT INTO public.planet_type OVERRIDING SYSTEM VALUE VALUES (3, 'Ice Giant', false, true, -200, true);
INSERT INTO public.planet_type OVERRIDING SYSTEM VALUE VALUES (4, 'Super Earth', true, true, 20, false);
INSERT INTO public.planet_type OVERRIDING SYSTEM VALUE VALUES (5, 'Hot Jupiter', false, false, 1000, false);


--
-- Data for Name: satellite; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (1, 'Luna', 384400, true, false, 3);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (2, 'Phobos', 9376, false, false, 4);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (3, 'Deimos', 23460, false, false, 4);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (4, 'Io', 421800, true, false, 5);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (5, 'Europa', 671100, true, true, 5);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (6, 'Ganymede', 1070400, true, true, 5);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (7, 'Callisto', 1882700, true, true, 5);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (8, 'Titan', 1221870, true, true, 6);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (9, 'Enceladus', 238020, true, true, 6);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (10, 'Mimas', 185520, true, false, 6);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (11, 'Dione', 377400, true, true, 6);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (12, 'Rhea', 527040, true, true, 6);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (13, 'Ariel', 191020, true, true, 7);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (14, 'Umbriel', 266300, true, false, 7);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (15, 'Titania', 435910, true, true, 7);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (16, 'Oberon', 583520, true, false, 7);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (17, 'Miranda', 129900, true, true, 7);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (18, 'Triton', 354759, true, true, 8);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (19, 'Nereid', 5513400, false, false, 8);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (20, 'Proteus', 117647, false, false, 8);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Yellow Dwarf', 1.00, true, 1, false);
INSERT INTO public.star VALUES (2, 'Sirius', 'White Main Sequence', 2.10, true, 1, true);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Red Supergiant', 11.60, true, 1, false);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 'Red Dwarf', 0.12, true, 1, false);
INSERT INTO public.star VALUES (5, 'Rigel', 'Blue Supergiant', 21.00, true, 1, true);
INSERT INTO public.star VALUES (6, 'Vega', 'White Main Sequence', 2.14, true, 1, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_type_planet_type_id_seq', 5, true);


--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.satellite_satellite_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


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
-- Name: planet_type planet_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_name_key UNIQUE (name);


--
-- Name: planet_type planet_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_pkey PRIMARY KEY (planet_type_id);


--
-- Name: satellite satellite_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_name_key UNIQUE (name);


--
-- Name: satellite satellite_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_pkey PRIMARY KEY (satellite_id);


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
-- Name: planet planet_planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_type_id_fkey FOREIGN KEY (planet_type_id) REFERENCES public.planet_type(planet_type_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: satellite satellite_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

