--
-- PostgreSQL database dump
--

\restrict FsmmBEgKSRUJ3rDreIjkJGM4cZ5wVU3LBLYtMmALS4vawLgIZuBpPQxGNw5Hnbp

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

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

--
-- Data for Name: formation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.formation (id, nom_formation) FROM stdin;
1	D‚veloppement Web
2	Data Science
\.


--
-- Data for Name: salle; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.salle (id, nom_salle) FROM stdin;
1	Salle A
2	Salle B
3	Salle C
\.


--
-- Data for Name: cohorte; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cohorte (id, nom_cohorte, jour_debut, jour_fin, formation_id, salle_id) FROM stdin;
1	Cohorte 1	\N	\N	1	1
2	Cohorte 2	\N	\N	2	2
\.


--
-- Data for Name: etat_presence; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.etat_presence (id, libelle) FROM stdin;
1	Pr‚sent
2	Absent
3	Retard
\.


--
-- Data for Name: heure_de_cours; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.heure_de_cours (id, heure_debut, heure_fin) FROM stdin;
1	17:00:00	18:00:00
2	18:00:00	19:00:00
\.


--
-- Data for Name: role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.role (id, nom_role) FROM stdin;
1	Apprenant
2	Enseignant
3	Coach
\.


--
-- Data for Name: session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.session (id, heure_debut, heure_fin, date, cohorte_id, heure_de_cours_id) FROM stdin;
1	17:00:00	18:00:00	2025-08-01	1	1
2	17:00:00	18:00:00	2025-08-02	2	2
\.


--
-- Data for Name: utilisateur; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.utilisateur (id, nom, prenom, email, role_id, cohorte_id) FROM stdin;
1	IKONGHO	ONYX	ikongho.onyx@gmail.com	3	1
2	ASSAMA	MANASSE	manase.assama@gmail.com	1	1
3	SYLVAIN	NTUMBA	sylvain.ntumba@gmail.com	2	1
4	MAGUY	KALUBI	maguy.kalubi@gmail.com	1	2
5	BLACK	CHARLIE	charlie.black@gmail.com	1	2
\.


--
-- Data for Name: presence; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.presence (id, date_presence, heure_checkin, session_id, utilisateur_id, etat_presence_id) FROM stdin;
1	2025-08-01	08:30:00	1	2	1
2	2025-08-01	\N	1	3	2
4	2025-08-02	\N	2	2	3
5	2025-08-02	09:00:00	2	3	1
3	2025-08-02	08:50:00	2	4	1
\.


--
-- Data for Name: justification; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.justification (id, utilisateur_id, presence_id, statut) FROM stdin;
1	3	2	Valid‚e
\.


--
-- Name: cohorte_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cohorte_id_seq', 2, true);


--
-- Name: etat_presence_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.etat_presence_id_seq', 3, true);


--
-- Name: formation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.formation_id_seq', 2, true);


--
-- Name: heure_de_cours_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.heure_de_cours_id_seq', 2, true);


--
-- Name: justification_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.justification_id_seq', 2, true);


--
-- Name: presence_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.presence_id_seq', 5, true);


--
-- Name: role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.role_id_seq', 3, true);


--
-- Name: salle_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.salle_id_seq', 3, true);


--
-- Name: session_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.session_id_seq', 2, true);


--
-- Name: utilisateur_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.utilisateur_id_seq', 5, true);


--
-- PostgreSQL database dump complete
--

\unrestrict FsmmBEgKSRUJ3rDreIjkJGM4cZ5wVU3LBLYtMmALS4vawLgIZuBpPQxGNw5Hnbp

