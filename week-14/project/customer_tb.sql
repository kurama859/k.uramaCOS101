--
-- PostgreSQL database dump
--

\restrict n4QY6XJzkoZL2NjapmmI9JKQkSqSTxgeVyyj9a4i1E69YeL8lHL1Obmrd5gI3tj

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
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    c_id integer NOT NULL,
    c_name character varying(100),
    c_age integer,
    c_email character varying(100),
    c_mobile character varying(20),
    eid integer,
    data_id integer
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer (c_id, c_name, c_age, c_email, c_mobile, eid, data_id) FROM stdin;
110	Musa Karim	35	musa.karim@gmail.com	08051234567	102	3
111	Lilian Jaiya	43	lilian.jaiya@gmail.com	08052345678	100	8
112	Arthur Musa	50	arthur.musa@gmail.com	07053456789	107	10
113	Philip Akonjo	41	philip.akonjo@gmail.com	08014567890	100	1
114	Marylene Mapa	33	marylene.mapa@gmail.com	08055678901	122	9
115	Oghenekaro Agor	50	oghenekaro.agor@gmail.com	07056789012	117	11
116	Adama Bree	23	adama.bree@gmail.com	08057890123	102	1
117	Okafor Mathias	45	okafor.mathias@gmail.com	08058901234	126	10
118	Samuel Adeleke	65	samuel.adeleke@gmail.com	07059012345	111	10
119	Lekan Tomire	29	lekan.tomire@gmail.com	08040123456	107	4
120	James Job	44	james.job@gmail.com	08051239876	100	8
121	Matthew Jakande	46	matthew.jakande@gmail.com	07032345678	127	4
122	Jordan Adegbayo	39	jordan.adegbayo@gmail.com	08033456789	101	4
\.


--
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (c_id);


--
-- PostgreSQL database dump complete
--

\unrestrict n4QY6XJzkoZL2NjapmmI9JKQkSqSTxgeVyyj9a4i1E69YeL8lHL1Obmrd5gI3tj

