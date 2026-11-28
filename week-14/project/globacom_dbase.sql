--
-- PostgreSQL database dump
--

\restrict ArM4SptX5GZs66G0vojSaI5MncMW3zVHOhqIFhd9KuvKtflXfhyM2lwkK7XAIRV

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
-- Name: dataplan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dataplan (
    data_id integer NOT NULL,
    data_size character varying(20),
    data_duration integer,
    data_price numeric(10,2)
);


ALTER TABLE public.dataplan OWNER TO postgres;

--
-- Name: department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.department (
    dept_managerid integer NOT NULL,
    dno integer,
    dname character varying(100),
    dlocation character varying(100),
    pno character varying(20)
);


ALTER TABLE public.department OWNER TO postgres;

--
-- Name: project; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project (
    pno integer NOT NULL,
    pname character varying(100),
    pduration character varying(30),
    project_managerid integer
);


ALTER TABLE public.project OWNER TO postgres;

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
-- Data for Name: dataplan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dataplan (data_id, data_size, data_duration, data_price) FROM stdin;
1	350MB	2	200.00
2	1.8GB	14	500.00
3	3.9GB	30	1000.00
4	7.5GB	30	1500.00
5	9.2GB	30	2000.00
6	10.8GB	30	2500.00
7	14GB	30	3000.00
8	18GB	30	4000.00
9	24GB	30	5000.00
10	29.9GB	30	8000.00
11	50GB	30	10000.00
\.


--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.department (dept_managerid, dno, dname, dlocation, pno) FROM stdin;
108	1	Administration	Ikeja	66
101	2	Account	Egbeda	11
100	3	Packaging	Ajah	44
120	4	Research	V.I	33
97	5	Account	Magodo	22
122	6	Operations	Mile 2	44
107	7	Packaging	Ketu	55
\.


--
-- Data for Name: project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project (pno, pname, pduration, project_managerid) FROM stdin;
11	A	9 Months	102
22	B	14 Months	97
33	C	16 Months	120
44	D	25 Months	108
55	E	9 Months	107
\.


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
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (c_id);


--
-- Name: dataplan dataplan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dataplan
    ADD CONSTRAINT dataplan_pkey PRIMARY KEY (data_id);


--
-- Name: department department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_pkey PRIMARY KEY (dept_managerid);


--
-- Name: staff employees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.staff
    ADD CONSTRAINT employees_pkey PRIMARY KEY (staff_id);


--
-- Name: project project_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project
    ADD CONSTRAINT project_pkey PRIMARY KEY (pno);


--
-- PostgreSQL database dump complete
--

\unrestrict ArM4SptX5GZs66G0vojSaI5MncMW3zVHOhqIFhd9KuvKtflXfhyM2lwkK7XAIRV

