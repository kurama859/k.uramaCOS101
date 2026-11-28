--
-- PostgreSQL database dump
--

\restrict xcMBAZmFFqDyVdDYSETbZexvnFS6t6X70UhG4HN1aiYjdfIyi2wApBYSDg4ChcA

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- Name: staff; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.staff (
    staff_id integer CONSTRAINT employees_eid_not_null NOT NULL,
    staff_name character varying(100),
    dno integer,
    staff_sal numeric(10,2),
    age integer,
    mobile character varying(15) NOT NULL
);


ALTER TABLE public.staff OWNER TO postgres;

--
-- Data for Name: staff; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.staff (staff_id, staff_name, dno, staff_sal, age, mobile) FROM stdin;
101	Alade Joy	2	250000.00	33	07012345678
100	Mustapha Ali	3	175000.00	32	07051234567
107	Alokwe Martin	7	380000.00	48	08061234567
97	Dankade Aminat	5	550000.00	40	09031234567
108	Josiah Joshua	1	120000.00	30	07032345678
102	Mankinde Mary	2	450000.00	55	08132345678
120	Adeleke Jane	4	200000.00	38	07022345678
122	Osahon Mark	6	320000.00	44	08152345678
117	Suleman Ajayi	3	800000.00	50	08162345678
104	Kuti Lawal	1	750000.00	35	08062345678
\.


--
-- Name: staff employees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.staff
    ADD CONSTRAINT employees_pkey PRIMARY KEY (staff_id);


--
-- PostgreSQL database dump complete
--

\unrestrict xcMBAZmFFqDyVdDYSETbZexvnFS6t6X70UhG4HN1aiYjdfIyi2wApBYSDg4ChcA

