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
-- Name: black_holes; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.black_holes (
    name character varying(30) NOT NULL,
    id integer,
    alien_species text,
    black_holes_id integer NOT NULL
);


ALTER TABLE public.black_holes OWNER TO freecodecamp;

--
-- Name: black_holes_black_holes_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.black_holes_black_holes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.black_holes_black_holes_id_seq OWNER TO freecodecamp;

--
-- Name: black_holes_black_holes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.black_holes_black_holes_id_seq OWNED BY public.black_holes.black_holes_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying(30) NOT NULL,
    galaxy_id integer NOT NULL,
    size integer,
    years_old integer,
    distance_from_earth numeric(3,2),
    my_opinion text,
    is_it_cool_or_nah boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.galaxy ALTER COLUMN galaxy_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.galaxy_galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    name character varying(30) NOT NULL,
    moon_id integer NOT NULL,
    size integer,
    years_old integer,
    distance_from_earth numeric(3,2),
    my_opinion text,
    is_it_cool_or_nah boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.moon ALTER COLUMN moon_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.moon_moon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    name character varying(30) NOT NULL,
    planet_id integer NOT NULL,
    size integer,
    years_old integer,
    distance_from_earth numeric(3,2),
    my_opinion text,
    is_it_cool_or_nah boolean,
    star_id integer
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(30) NOT NULL,
    star_id integer NOT NULL,
    size integer,
    years_old integer,
    distance_from_earth numeric(3,2),
    my_opinion text,
    is_it_cool_or_nah boolean,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.star ALTER COLUMN star_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.star_star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: black_holes black_holes_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes ALTER COLUMN black_holes_id SET DEFAULT nextval('public.black_holes_black_holes_id_seq'::regclass);


--
-- Data for Name: black_holes; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.black_holes VALUES ('BIG GUY', 1, 'N/A', 1);
INSERT INTO public.black_holes VALUES ('Medium guy', 2, 'N/A', 2);
INSERT INTO public.black_holes VALUES ('Lil guy', 3, 'maybe but theyre hiding', 3);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('milky way', 1, 3, 1, 9.99, 'its alright I guess', true);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('red galaxy', 2, 5, 7, 8.88, 'meh', false);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('blue galaxy', 3, 4, 8, 2.33, 'its nice and blue', true);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('galaxy hoodie from 2012', 4, 2012, 20, 0.00, 'whatttt swag', true);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('evil galaxy', 8, 4, 8, 2.33, 'its evil and blue', true);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('death galaxy', 9, 22, 20, 0.10, 'avoid at all costs', true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('cheese', 1, 32, 2, 7.00, 'yummy', true, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('luna', 4, 27, 4, 0.40, 'the classic', true, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('phobos', 5, 2, 4, 1.50, 'potato shaped', false, 4);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('deimos', 6, 1, 4, 1.60, 'even smaller potato', false, 4);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('io', 7, 18, 4, 6.20, 'volcano party', true, 5);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('europa', 8, 16, 4, 6.20, 'secret ocean', true, 5);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('ganymede', 9, 26, 4, 6.20, 'biggest moon', true, 5);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('callisto', 10, 24, 4, 6.20, 'very cratered', false, 5);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('titan', 11, 25, 4, 9.50, 'has an atmosphere', true, 6);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('enceladus', 12, 5, 4, 9.50, 'geysers', true, 6);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('mimas', 13, 4, 4, 9.50, 'looks like a death star', true, 6);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('rhea', 14, 7, 4, 9.50, 'solid', false, 6);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('titania', 15, 8, 4, 9.10, 'fairy queen', true, 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('oberon', 16, 8, 4, 9.10, 'king of the fairies', true, 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('miranda', 17, 3, 4, 9.10, 'patchwork', true, 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('triton', 18, 14, 4, 9.90, 'orbits backwards', true, 3);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('charon', 19, 6, 4, 8.80, 'plutos buddy', true, 2);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('nix', 20, 1, 4, 8.80, 'tiny', false, 2);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('lopsided', 2, 4, 8, 2.33, 'not true sphere boo', true, 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('dusty', 3, 22, 20, 0.10, 'cold', true, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('earth', 1, 32, 2, 7.00, 'mid', false, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('mercury', 5, 3, 4, 7.70, 'too hot', false, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('venus', 6, 9, 4, 4.10, 'also too hot', false, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('jupiter', 7, 99, 5, 6.30, 'absolute unit', true, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('saturn', 8, 85, 5, 9.50, 'nice rings', true, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('uranus', 9, 40, 5, 9.10, 'sideways', false, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('kepler', 10, 15, 6, 3.30, 'mysterious', true, 2);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('gliese', 11, 18, 3, 5.50, 'could be cozy', true, 2);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('trappist', 12, 11, 7, 2.20, 'seven siblings', true, 2);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('MARS', 4, 22, 20, 0.10, 'would live here', true, 3);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('pluto', 2, 5, 7, 8.88, 'does he even count', false, 3);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('NEPTUNE', 3, 4, 8, 2.33, 'its nice and blue', true, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('brightguy', 1, 43, 1, 9.00, 'wow so bright', true, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('sirius', 2, 20, 2, 8.60, 'dog star, respect', true, 2);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('betelgeuse', 3, 50, 8, 6.40, 'about to explode', true, 2);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('proxima', 4, 12, 4, 4.20, 'tiny but close', false, 2);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('vega', 5, 25, 5, 2.50, 'very blue', true, 3);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('polaris', 6, 35, 7, 4.30, 'north star, reliable', true, 3);


--
-- Name: black_holes_black_holes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.black_holes_black_holes_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 9, true);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: black_holes black_holes_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_id_key UNIQUE (id);


--
-- Name: black_holes black_holes_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_name_unique UNIQUE (name);


--
-- Name: black_holes black_holes_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_pkey PRIMARY KEY (black_holes_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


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

