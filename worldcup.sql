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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    year integer NOT NULL,
    round character varying(30) NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (25, 2018, 'Final', 1222, 1223, 4, 2);
INSERT INTO public.games VALUES (26, 2018, 'Third Place', 1224, 1225, 2, 0);
INSERT INTO public.games VALUES (27, 2018, 'Semi-Final', 1223, 1225, 2, 1);
INSERT INTO public.games VALUES (28, 2018, 'Semi-Final', 1222, 1224, 1, 0);
INSERT INTO public.games VALUES (29, 2018, 'Quarter-Final', 1223, 1231, 3, 2);
INSERT INTO public.games VALUES (30, 2018, 'Quarter-Final', 1225, 1233, 2, 0);
INSERT INTO public.games VALUES (31, 2018, 'Quarter-Final', 1224, 1235, 2, 1);
INSERT INTO public.games VALUES (32, 2018, 'Quarter-Final', 1222, 1237, 2, 0);
INSERT INTO public.games VALUES (33, 2018, 'Eighth-Final', 1225, 1239, 2, 1);
INSERT INTO public.games VALUES (34, 2018, 'Eighth-Final', 1233, 1241, 1, 0);
INSERT INTO public.games VALUES (35, 2018, 'Eighth-Final', 1224, 1243, 3, 2);
INSERT INTO public.games VALUES (36, 2018, 'Eighth-Final', 1235, 1245, 2, 0);
INSERT INTO public.games VALUES (37, 2018, 'Eighth-Final', 1223, 1247, 2, 1);
INSERT INTO public.games VALUES (38, 2018, 'Eighth-Final', 1231, 1249, 2, 1);
INSERT INTO public.games VALUES (39, 2018, 'Eighth-Final', 1237, 1251, 2, 1);
INSERT INTO public.games VALUES (40, 2018, 'Eighth-Final', 1222, 1253, 4, 3);
INSERT INTO public.games VALUES (41, 2014, 'Final', 1254, 1253, 1, 0);
INSERT INTO public.games VALUES (42, 2014, 'Third Place', 1256, 1235, 3, 0);
INSERT INTO public.games VALUES (43, 2014, 'Semi-Final', 1253, 1256, 1, 0);
INSERT INTO public.games VALUES (44, 2014, 'Semi-Final', 1254, 1235, 7, 1);
INSERT INTO public.games VALUES (45, 2014, 'Quarter-Final', 1256, 1263, 1, 0);
INSERT INTO public.games VALUES (46, 2014, 'Quarter-Final', 1253, 1224, 1, 0);
INSERT INTO public.games VALUES (47, 2014, 'Quarter-Final', 1235, 1239, 2, 1);
INSERT INTO public.games VALUES (48, 2014, 'Quarter-Final', 1254, 1222, 1, 0);
INSERT INTO public.games VALUES (49, 2014, 'Eighth-Final', 1235, 1271, 2, 1);
INSERT INTO public.games VALUES (50, 2014, 'Eighth-Final', 1239, 1237, 2, 0);
INSERT INTO public.games VALUES (51, 2014, 'Eighth-Final', 1222, 1275, 2, 0);
INSERT INTO public.games VALUES (52, 2014, 'Eighth-Final', 1254, 1277, 2, 1);
INSERT INTO public.games VALUES (53, 2014, 'Eighth-Final', 1256, 1245, 2, 1);
INSERT INTO public.games VALUES (54, 2014, 'Eighth-Final', 1263, 1281, 2, 1);
INSERT INTO public.games VALUES (55, 2014, 'Eighth-Final', 1253, 1241, 1, 0);
INSERT INTO public.games VALUES (56, 2014, 'Eighth-Final', 1224, 1285, 2, 1);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (1222, 'France');
INSERT INTO public.teams VALUES (1223, 'Croatia');
INSERT INTO public.teams VALUES (1224, 'Belgium');
INSERT INTO public.teams VALUES (1225, 'England');
INSERT INTO public.teams VALUES (1231, 'Russia');
INSERT INTO public.teams VALUES (1233, 'Sweden');
INSERT INTO public.teams VALUES (1235, 'Brazil');
INSERT INTO public.teams VALUES (1237, 'Uruguay');
INSERT INTO public.teams VALUES (1239, 'Colombia');
INSERT INTO public.teams VALUES (1241, 'Switzerland');
INSERT INTO public.teams VALUES (1243, 'Japan');
INSERT INTO public.teams VALUES (1245, 'Mexico');
INSERT INTO public.teams VALUES (1247, 'Denmark');
INSERT INTO public.teams VALUES (1249, 'Spain');
INSERT INTO public.teams VALUES (1251, 'Portugal');
INSERT INTO public.teams VALUES (1253, 'Argentina');
INSERT INTO public.teams VALUES (1254, 'Germany');
INSERT INTO public.teams VALUES (1256, 'Netherlands');
INSERT INTO public.teams VALUES (1263, 'Costa Rica');
INSERT INTO public.teams VALUES (1271, 'Chile');
INSERT INTO public.teams VALUES (1275, 'Nigeria');
INSERT INTO public.teams VALUES (1277, 'Algeria');
INSERT INTO public.teams VALUES (1281, 'Greece');
INSERT INTO public.teams VALUES (1285, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 56, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 1285, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games games_opponent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games games_winner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_winner_id_fkey FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--


