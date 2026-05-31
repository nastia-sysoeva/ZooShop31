--
-- PostgreSQL database dump
--

-- Dumped from database version 16.1
-- Dumped by pg_dump version 16.1

-- Started on 2026-05-31 14:14:34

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
-- TOC entry 228 (class 1259 OID 19976)
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 19975)
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_id_seq OWNER TO postgres;

--
-- TOC entry 4905 (class 0 OID 0)
-- Dependencies: 227
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- TOC entry 220 (class 1259 OID 19940)
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manufacturers (
    id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.manufacturers OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 19939)
-- Name: manufacturers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.manufacturers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.manufacturers_id_seq OWNER TO postgres;

--
-- TOC entry 4906 (class 0 OID 0)
-- Dependencies: 219
-- Name: manufacturers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.manufacturers_id_seq OWNED BY public.manufacturers.id;


--
-- TOC entry 237 (class 1259 OID 20057)
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    id integer NOT NULL,
    order_id integer NOT NULL,
    product_id integer NOT NULL,
    count integer NOT NULL
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 20056)
-- Name: order_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_items_id_seq OWNER TO postgres;

--
-- TOC entry 4907 (class 0 OID 0)
-- Dependencies: 236
-- Name: order_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_items_id_seq OWNED BY public.order_items.id;


--
-- TOC entry 235 (class 1259 OID 20034)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    order_date date NOT NULL,
    delivery_date date NOT NULL,
    pickup_point_id integer NOT NULL,
    user_id integer NOT NULL,
    recieve_code integer NOT NULL,
    status_id integer NOT NULL
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 20032)
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO postgres;

--
-- TOC entry 4908 (class 0 OID 0)
-- Dependencies: 233
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- TOC entry 234 (class 1259 OID 20033)
-- Name: orders_recieve_code_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_recieve_code_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_recieve_code_seq OWNER TO postgres;

--
-- TOC entry 4909 (class 0 OID 0)
-- Dependencies: 234
-- Name: orders_recieve_code_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_recieve_code_seq OWNED BY public.orders.recieve_code;


--
-- TOC entry 222 (class 1259 OID 19949)
-- Name: pickup_points; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pickup_points (
    id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.pickup_points OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 19948)
-- Name: pickup_points_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pickup_points_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pickup_points_id_seq OWNER TO postgres;

--
-- TOC entry 4910 (class 0 OID 0)
-- Dependencies: 221
-- Name: pickup_points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pickup_points_id_seq OWNED BY public.pickup_points.id;


--
-- TOC entry 232 (class 1259 OID 20001)
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id integer NOT NULL,
    article character varying DEFAULT 'Z000'::character varying NOT NULL,
    name character varying NOT NULL,
    unit_id integer NOT NULL,
    price numeric NOT NULL,
    supplier_id integer NOT NULL,
    manufacturer_id integer NOT NULL,
    category_id integer NOT NULL,
    discount integer NOT NULL,
    in_stock integer NOT NULL,
    description character varying DEFAULT '-'::character varying NOT NULL,
    picture_path character varying DEFAULT 'Pictures/picture.jpg'::character varying NOT NULL
);


ALTER TABLE public.products OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 20000)
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO postgres;

--
-- TOC entry 4911 (class 0 OID 0)
-- Dependencies: 231
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- TOC entry 216 (class 1259 OID 19922)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 19921)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO postgres;

--
-- TOC entry 4912 (class 0 OID 0)
-- Dependencies: 215
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- TOC entry 224 (class 1259 OID 19958)
-- Name: statuses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.statuses (
    id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.statuses OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 19957)
-- Name: statuses_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.statuses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.statuses_id_seq OWNER TO postgres;

--
-- TOC entry 4913 (class 0 OID 0)
-- Dependencies: 223
-- Name: statuses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.statuses_id_seq OWNED BY public.statuses.id;


--
-- TOC entry 218 (class 1259 OID 19931)
-- Name: suppliers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.suppliers (
    id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.suppliers OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 19930)
-- Name: suppliers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.suppliers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.suppliers_id_seq OWNER TO postgres;

--
-- TOC entry 4914 (class 0 OID 0)
-- Dependencies: 217
-- Name: suppliers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.suppliers_id_seq OWNED BY public.suppliers.id;


--
-- TOC entry 226 (class 1259 OID 19967)
-- Name: units; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.units (
    id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.units OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 19966)
-- Name: units_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.units_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.units_id_seq OWNER TO postgres;

--
-- TOC entry 4915 (class 0 OID 0)
-- Dependencies: 225
-- Name: units_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.units_id_seq OWNED BY public.units.id;


--
-- TOC entry 230 (class 1259 OID 19985)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    role_id integer NOT NULL,
    surname character varying NOT NULL,
    name character varying NOT NULL,
    patronymic character varying NOT NULL,
    login character varying NOT NULL,
    password character varying NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 19984)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 4916 (class 0 OID 0)
-- Dependencies: 229
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4691 (class 2604 OID 19979)
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- TOC entry 4687 (class 2604 OID 19943)
-- Name: manufacturers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturers ALTER COLUMN id SET DEFAULT nextval('public.manufacturers_id_seq'::regclass);


--
-- TOC entry 4699 (class 2604 OID 20060)
-- Name: order_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items ALTER COLUMN id SET DEFAULT nextval('public.order_items_id_seq'::regclass);


--
-- TOC entry 4697 (class 2604 OID 20037)
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- TOC entry 4698 (class 2604 OID 20038)
-- Name: orders recieve_code; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN recieve_code SET DEFAULT nextval('public.orders_recieve_code_seq'::regclass);


--
-- TOC entry 4688 (class 2604 OID 19952)
-- Name: pickup_points id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pickup_points ALTER COLUMN id SET DEFAULT nextval('public.pickup_points_id_seq'::regclass);


--
-- TOC entry 4693 (class 2604 OID 20004)
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- TOC entry 4685 (class 2604 OID 19925)
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- TOC entry 4689 (class 2604 OID 19961)
-- Name: statuses id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.statuses ALTER COLUMN id SET DEFAULT nextval('public.statuses_id_seq'::regclass);


--
-- TOC entry 4686 (class 2604 OID 19934)
-- Name: suppliers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers ALTER COLUMN id SET DEFAULT nextval('public.suppliers_id_seq'::regclass);


--
-- TOC entry 4690 (class 2604 OID 19970)
-- Name: units id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.units ALTER COLUMN id SET DEFAULT nextval('public.units_id_seq'::regclass);


--
-- TOC entry 4692 (class 2604 OID 19988)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4890 (class 0 OID 19976)
-- Dependencies: 228
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.categories (id, name) VALUES (1, 'Корма для кошек');
INSERT INTO public.categories (id, name) VALUES (2, 'Корма для собак');
INSERT INTO public.categories (id, name) VALUES (3, 'Наполнители');
INSERT INTO public.categories (id, name) VALUES (4, 'Игрушки');
INSERT INTO public.categories (id, name) VALUES (5, 'Клетки и переноски');
INSERT INTO public.categories (id, name) VALUES (6, 'Амуниция');
INSERT INTO public.categories (id, name) VALUES (7, 'Гигиена');
INSERT INTO public.categories (id, name) VALUES (8, 'Аксессуары');
INSERT INTO public.categories (id, name) VALUES (9, 'Лакомства');
INSERT INTO public.categories (id, name) VALUES (10, 'Домики и лежанки');
INSERT INTO public.categories (id, name) VALUES (11, 'Миски и поилки');
INSERT INTO public.categories (id, name) VALUES (12, 'Корма для птиц');
INSERT INTO public.categories (id, name) VALUES (13, 'Корма для грызунов');
INSERT INTO public.categories (id, name) VALUES (14, 'Средства защиты');
INSERT INTO public.categories (id, name) VALUES (15, 'Корма для рыб');
INSERT INTO public.categories (id, name) VALUES (16, 'Корма для рептилий');
INSERT INTO public.categories (id, name) VALUES (17, 'Витамины');


--
-- TOC entry 4882 (class 0 OID 19940)
-- Dependencies: 220
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.manufacturers (id, name) VALUES (1, 'Royal Canin');
INSERT INTO public.manufacturers (id, name) VALUES (2, 'Purina');
INSERT INTO public.manufacturers (id, name) VALUES (3, 'CatsBest');
INSERT INTO public.manufacturers (id, name) VALUES (4, 'Фабрика игрушек');
INSERT INTO public.manufacturers (id, name) VALUES (5, 'Ferplast');
INSERT INTO public.manufacturers (id, name) VALUES (6, 'Hunter');
INSERT INTO public.manufacturers (id, name) VALUES (7, 'Hill''s');
INSERT INTO public.manufacturers (id, name) VALUES (8, 'Beaphar');
INSERT INTO public.manufacturers (id, name) VALUES (9, 'GimCat');
INSERT INTO public.manufacturers (id, name) VALUES (10, 'Acana');
INSERT INTO public.manufacturers (id, name) VALUES (11, 'Orijen');
INSERT INTO public.manufacturers (id, name) VALUES (12, 'ЗооМаркет');
INSERT INTO public.manufacturers (id, name) VALUES (13, 'Trixie');
INSERT INTO public.manufacturers (id, name) VALUES (14, 'Vitakraft');
INSERT INTO public.manufacturers (id, name) VALUES (15, 'Savic');
INSERT INTO public.manufacturers (id, name) VALUES (16, 'Versele-Laga');
INSERT INTO public.manufacturers (id, name) VALUES (17, 'Pedigree');
INSERT INTO public.manufacturers (id, name) VALUES (18, 'Tetra');
INSERT INTO public.manufacturers (id, name) VALUES (19, 'Iv San Bernard');
INSERT INTO public.manufacturers (id, name) VALUES (20, 'Умный хвост');
INSERT INTO public.manufacturers (id, name) VALUES (21, 'Flexi');


--
-- TOC entry 4899 (class 0 OID 20057)
-- Dependencies: 237
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (1, 1, 1, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (2, 2, 2, 2);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (3, 3, 5, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (4, 4, 3, 3);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (5, 5, 6, 2);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (6, 6, 10, 5);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (7, 7, 11, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (8, 8, 14, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (9, 9, 15, 2);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (10, 10, 16, 2);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (11, 11, 17, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (12, 12, 20, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (13, 13, 24, 2);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (14, 14, 1, 2);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (15, 15, 9, 2);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (16, 16, 5, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (17, 17, 7, 2);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (18, 18, 13, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (19, 19, 11, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (20, 20, 21, 3);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (21, 1, 4, 2);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (22, 2, 7, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (23, 3, 25, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (24, 4, 8, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (25, 5, 29, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (26, 6, 21, 2);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (27, 7, 12, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (28, 8, 18, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (29, 9, 19, 3);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (30, 10, 22, 3);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (31, 11, 23, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (32, 12, 26, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (33, 13, 28, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (34, 14, 2, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (35, 15, 25, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (36, 16, 6, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (37, 17, 8, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (38, 18, 27, 2);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (39, 19, 12, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (40, 20, 22, 2);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (41, 1, 9, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (42, 4, 13, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (43, 12, 30, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (44, 14, 4, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (45, 16, 29, 1);
INSERT INTO public.order_items (id, order_id, product_id, count) VALUES (46, 20, 26, 1);


--
-- TOC entry 4897 (class 0 OID 20034)
-- Dependencies: 235
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (1, '2026-02-01', '2026-02-08', 5, 10, 1001, 1);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (2, '2026-02-03', '2026-02-10', 12, 11, 1002, 1);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (3, '2026-02-05', '2026-02-12', 8, 12, 1003, 1);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (4, '2026-02-07', '2026-02-14', 21, 13, 1004, 1);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (5, '2026-02-09', '2026-02-16', 15, 14, 1005, 1);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (6, '2026-02-11', '2026-02-18', 3, 15, 1006, 1);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (7, '2026-02-13', '2026-02-20', 27, 16, 1007, 1);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (8, '2026-02-15', '2026-02-22', 9, 1, 1008, 1);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (9, '2026-02-17', '2026-02-24', 18, 2, 1009, 2);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (10, '2026-02-19', '2026-02-26', 30, 3, 1010, 2);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (11, '2026-02-21', '2026-02-28', 11, 4, 1011, 2);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (12, '2026-02-23', '2026-03-02', 22, 5, 1012, 2);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (13, '2026-02-25', '2026-03-04', 14, 6, 1013, 3);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (14, '2026-02-27', '2026-03-06', 7, 7, 1014, 1);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (15, '2026-03-01', '2026-03-08', 19, 8, 1015, 2);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (16, '2026-03-03', '2026-03-10', 25, 9, 1016, 2);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (17, '2026-03-05', '2026-03-12', 2, 10, 1017, 1);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (18, '2026-03-07', '2026-03-14', 31, 11, 1018, 1);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (19, '2026-03-09', '2026-03-16', 16, 12, 1019, 3);
INSERT INTO public.orders (id, order_date, delivery_date, pickup_point_id, user_id, recieve_code, status_id) VALUES (20, '2026-03-11', '2026-03-18', 24, 13, 1020, 2);


--
-- TOC entry 4884 (class 0 OID 19949)
-- Dependencies: 222
-- Data for Name: pickup_points; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.pickup_points (id, name) VALUES (1, '394000, г. Воронеж, ул. Ленина, 12');
INSERT INTO public.pickup_points (id, name) VALUES (2, '394018, г. Воронеж, пр. Революции, 24');
INSERT INTO public.pickup_points (id, name) VALUES (3, '394019, г. Воронеж, ул. Плехановская, 33');
INSERT INTO public.pickup_points (id, name) VALUES (4, '394020, г. Воронеж, ул. Кольцовская, 41');
INSERT INTO public.pickup_points (id, name) VALUES (5, '394021, г. Воронеж, Московский пр., 88');
INSERT INTO public.pickup_points (id, name) VALUES (6, '394026, г. Воронеж, ул. Владимира Невского, 15');
INSERT INTO public.pickup_points (id, name) VALUES (7, '394028, г. Воронеж, ул. Хользунова, 56');
INSERT INTO public.pickup_points (id, name) VALUES (8, '394029, г. Воронеж, ул. 9 Января, 117');
INSERT INTO public.pickup_points (id, name) VALUES (9, '394030, г. Воронеж, ул. Остужева, 22');
INSERT INTO public.pickup_points (id, name) VALUES (10, '394033, г. Воронеж, Ленинский пр., 105');
INSERT INTO public.pickup_points (id, name) VALUES (11, '394034, г. Воронеж, ул. Димитрова, 79');
INSERT INTO public.pickup_points (id, name) VALUES (12, '394036, г. Воронеж, ул. Броневая, 3');
INSERT INTO public.pickup_points (id, name) VALUES (13, '394038, г. Воронеж, ул. Перевёрткина, 31');
INSERT INTO public.pickup_points (id, name) VALUES (14, '394040, г. Воронеж, ул. Ростовская, 48');
INSERT INTO public.pickup_points (id, name) VALUES (15, '394042, г. Воронеж, ул. Антонова-Овсеенко, 27');
INSERT INTO public.pickup_points (id, name) VALUES (16, '394043, г. Воронеж, ул. Шишкова, 64');
INSERT INTO public.pickup_points (id, name) VALUES (17, '394045, г. Воронеж, ул. Беговая, 5');
INSERT INTO public.pickup_points (id, name) VALUES (18, '394047, г. Воронеж, ул. Героев Сибиряков, 73');
INSERT INTO public.pickup_points (id, name) VALUES (19, '394049, г. Воронеж, ул. Транспортная, 59');
INSERT INTO public.pickup_points (id, name) VALUES (20, '394051, г. Воронеж, ул. Олеко Дундича, 18');
INSERT INTO public.pickup_points (id, name) VALUES (21, '394053, г. Воронеж, ул. Минская, 42');
INSERT INTO public.pickup_points (id, name) VALUES (22, '394055, г. Воронеж, ул. 20 лет Октября, 96');
INSERT INTO public.pickup_points (id, name) VALUES (23, '394056, г. Воронеж, ул. Фридриха Энгельса, 61');
INSERT INTO public.pickup_points (id, name) VALUES (24, '394057, г. Воронеж, ул. Карла Маркса, 84');
INSERT INTO public.pickup_points (id, name) VALUES (25, '394058, г. Воронеж, ул. Степана Разина, 37');
INSERT INTO public.pickup_points (id, name) VALUES (26, '394059, г. Воронеж, ул. Софьи Перовской, 11');
INSERT INTO public.pickup_points (id, name) VALUES (27, '394061, г. Воронеж, ул. Пирогова, 50');
INSERT INTO public.pickup_points (id, name) VALUES (28, '394062, г. Воронеж, Бульвар Победы, 29');
INSERT INTO public.pickup_points (id, name) VALUES (29, '394063, г. Воронеж, ул. Генерала Лизюкова, 43');
INSERT INTO public.pickup_points (id, name) VALUES (30, '394064, г. Воронеж, ул. Маршала Жукова, 6');
INSERT INTO public.pickup_points (id, name) VALUES (31, '394065, г. Воронеж, ул. Южно-Моравская, 19');
INSERT INTO public.pickup_points (id, name) VALUES (32, '394066, г. Воронеж, ул. Перевёрткина, 14');
INSERT INTO public.pickup_points (id, name) VALUES (33, '394068, г. Воронеж, ул. Ленинградская, 52');
INSERT INTO public.pickup_points (id, name) VALUES (34, '394070, г. Воронеж, ул. Машиностроителей, 38');
INSERT INTO public.pickup_points (id, name) VALUES (35, '394071, г. Воронеж, ул. 45 Стрелковой Дивизии, 101');
INSERT INTO public.pickup_points (id, name) VALUES (36, '394075, г. Воронеж, ул. Краснознамённая, 22');


--
-- TOC entry 4894 (class 0 OID 20001)
-- Dependencies: 232
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (1, 'Z001', 'Корм Royal Canin Sterilised', 1, 1200, 1, 1, 1, 5, 20, 'Сухой корм для стерилизованных кошек, сбалансированный состав', 'Pictures/rc_sterilised.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (2, 'Z002', 'Корм Purina Pro Plan Puppy', 1, 950, 2, 2, 2, 10, 15, 'Для щенков крупных пород, с курицей и рисом', 'Pictures/proplan_puppy.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (3, 'Z003', 'Наполнитель CatsBest комкующийся', 2, 450, 1, 3, 3, 0, 8, 'Древесный, 5 л, комкующийся, без пыли', 'Pictures/catsbest_5l.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (4, 'Z004', 'Игрушка-мышь с кошачьей мятой', 3, 180, 3, 4, 4, 20, 30, 'Интерактивная, с натуральной мятой, пищалка', 'Pictures/mouse_catnip.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (5, 'Z005', 'Клетка Ferplast два яруса', 3, 2500, 1, 5, 5, 15, 5, 'Для хорьков и крыс, 60×40×50 см', 'Pictures/ferplast_2floor.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (6, 'Z006', 'Поводок Hunter нейлоновый', 3, 600, 4, 6, 6, 7, 12, 'Длина 2 м, ширина 2.5 см, карабин', 'Pictures/hunter_leash.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (7, 'Z007', 'Корм Hill''s i/d Low Fat', 1, 1400, 2, 7, 2, 12, 10, 'Диетический, для собак с чувствительным пищеварением', 'Pictures/hills_id_lowfat.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (8, 'Z008', 'Шампунь Beaphar с ромашкой', 4, 320, 1, 8, 7, 0, 25, 'Для собак и кошек, 250 мл', 'Pictures/beaphar_chamomile.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (9, 'Z009', 'Когтеточка настенная 50 см', 3, 990, 3, 4, 8, 18, 7, 'Сизаль, самоклеящаяся основа', 'Pictures/kogtetochka_50.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (10, 'Z010', 'Лакомство GimCat подушечки', 2, 150, 4, 9, 9, 0, 40, 'Витаминные подушечки с таурином, 50 г', 'Pictures/gimcat_treats.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (11, 'Z011', 'Корм Acana Pacifica', 1, 1650, 5, 10, 2, 8, 9, 'Беззерновой, с сельдью и камбалой', 'Pictures/acana_pacifica.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (12, 'Z012', 'Корм Orijen Original', 1, 1850, 5, 11, 1, 5, 6, 'Высокобелковый, 85% мяса', 'Pictures/orijen_original.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (13, 'Z013', 'Наполнитель Zeolit силикагель', 2, 890, 1, 12, 3, 10, 4, 'Силикагелевый, 3.8 л, абсорбирует запах', 'Pictures/zeolit_38l.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (14, 'Z014', 'Домик для кошек мягкий', 3, 1300, 3, 13, 10, 5, 2, 'Синтепон, съёмный чехол, 45×45 см', 'Pictures/trixie_bed.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (15, 'Z015', 'Миска двойная Ferplast', 3, 490, 1, 5, 11, 0, 18, 'Нержавеющая сталь, 0.5+0.5 л', 'Pictures/ferplast_bowl.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (16, 'Z016', 'Корм для попугаев Prestige', 2, 320, 4, 14, 12, 0, 14, 'Зерновая смесь для средних попугаев, 1 кг', 'Pictures/prestige_parrot.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (17, 'Z017', 'Переноска для грызунов', 3, 750, 1, 15, 5, 12, 3, 'Пластик, с ручкой, 25×15×20 см', 'Pictures/savic_carrier.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (18, 'Z018', 'Расческа-пуходерка', 3, 220, 6, 13, 7, 0, 22, 'С металлическими зубчиками, антистатик', 'Pictures/trixie_slicker.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (19, 'Z019', 'Корм для хомяков Little One', 2, 180, 2, 16, 13, 0, 30, 'Зерновая смесь с витаминами, 400 г', 'Pictures/versele_laga_hamster.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (20, 'Z020', 'Ошейник от блох Beaphar', 3, 350, 6, 8, 14, 7, 11, 'Для кошек, длительность 8 месяцев', 'Pictures/beaphar_collar.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (21, 'Z021', 'Лакомство для собак Pedigree Dentastix', 2, 280, 4, 17, 9, 10, 45, '7 палочек, для чистки зубов', 'Pictures/dentastix.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (22, 'Z022', 'Игрушка-колокольчик для попугая', 3, 90, 3, 4, 4, 0, 60, 'Акрил, с бубенцом', 'Pictures/bell_toy.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (23, 'Z023', 'Корм для аквариумных рыб TetraMin', 4, 430, 1, 18, 15, 5, 17, 'Хлопья для всех тропических рыб, 100 мл', 'Pictures/tetra_min.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (24, 'Z024', 'Спрей для ухода за шерстью', 4, 380, 5, 19, 7, 20, 8, 'Кондиционер без смывания, 200 мл', 'Pictures/ivsb_spray.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (25, 'Z025', 'Бюстгальтер для собак (послеопер.)', 3, 950, 6, 13, 6, 15, 0, 'Фиксирующий, для стерилизованных сук, размер S', 'Pictures/trixie_postop.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (26, 'Z026', 'Трава для кошек в горшке', 3, 180, 1, 14, 8, 0, 12, 'Овес, 10 см, свежая зелень', 'Pictures/cat_grass.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (27, 'Z027', 'Подстилка впитывающая', 2, 350, 4, 20, 7, 0, 25, '60×60 см, 5 шт, многослойная', 'Pictures/smarttail_mat.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (28, 'Z028', 'Корм для черепах Reptomin', 5, 290, 1, 18, 16, 0, 9, 'Гранулы для водных черепах, 250 мл', 'Pictures/tetra_reptomin.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (29, 'Z029', 'Поводок-рулетка Flexi', 3, 1400, 4, 21, 6, 25, 0, 'Автоматическая, до 5 м, для собак до 25 кг', 'Pictures/flexi_tape.jpg');
INSERT INTO public.products (id, article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, in_stock, description, picture_path) VALUES (30, 'Z030', 'Витамины для хорьков', 2, 320, 6, 8, 17, 10, 6, 'Паста с витаминами, 50 г', 'Pictures/beaphar_ferret.jpg');


--
-- TOC entry 4878 (class 0 OID 19922)
-- Dependencies: 216
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.roles (id, name) VALUES (1, 'Администратор');
INSERT INTO public.roles (id, name) VALUES (2, 'Менеджер');
INSERT INTO public.roles (id, name) VALUES (3, 'Авторизированный клиент');


--
-- TOC entry 4886 (class 0 OID 19958)
-- Dependencies: 224
-- Data for Name: statuses; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.statuses (id, name) VALUES (1, 'Завершен');
INSERT INTO public.statuses (id, name) VALUES (2, 'Новый');
INSERT INTO public.statuses (id, name) VALUES (3, 'Отменен');


--
-- TOC entry 4880 (class 0 OID 19931)
-- Dependencies: 218
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.suppliers (id, name) VALUES (1, 'ЗооПром');
INSERT INTO public.suppliers (id, name) VALUES (2, 'КормЦентр');
INSERT INTO public.suppliers (id, name) VALUES (3, 'ИП Иванов');
INSERT INTO public.suppliers (id, name) VALUES (4, 'ЗооТрейд');
INSERT INTO public.suppliers (id, name) VALUES (5, 'ЗооЛюкс');
INSERT INTO public.suppliers (id, name) VALUES (6, 'ВетСнаб');


--
-- TOC entry 4888 (class 0 OID 19967)
-- Dependencies: 226
-- Data for Name: units; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.units (id, name) VALUES (1, 'кг');
INSERT INTO public.units (id, name) VALUES (2, 'упак');
INSERT INTO public.units (id, name) VALUES (3, 'шт');
INSERT INTO public.units (id, name) VALUES (4, 'флакон');
INSERT INTO public.units (id, name) VALUES (5, 'банка');


--
-- TOC entry 4892 (class 0 OID 19985)
-- Dependencies: 230
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (1, 1, 'Воронцова', 'Екатерина', 'Дмитриевна', 'admin.vrn1@zoovoronezh.ru', 'aDm4nV');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (2, 1, 'Кораблёв', 'Андрей', 'Игоревич', 'korablev.a@zoo36.ru', 'K9rB7s');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (3, 1, 'Соболева', 'Ирина', 'Викторовна', 'soboleva.iv@vetvrn.ru', '3xYpLq');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (4, 1, 'Мещеряков', 'Денис', 'Алексеевич', 'meshcher@zooadmin.ru', 'M8sWzP');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (5, 2, 'Ткачёва', 'Светлана', 'Петровна', 'tkacheva.sp@zoo36.ru', 'tK5fN2');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (6, 2, 'Жилин', 'Сергей', 'Владимирович', 'zhilin.sv@mail36.ru', 'JlN9wQ');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (7, 2, 'Панина', 'Ольга', 'Юрьевна', 'panina.oy@tutanota.com', 'oP4xR8');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (8, 2, 'Родионов', 'Павел', 'Сергеевич', 'rodionov.ps@yahoo.com', 'RdS7jK');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (9, 2, 'Швецова', 'Наталья', 'Ильинична', 'shvetsova.ni@outlook.com', 'nW3zM6');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (10, 3, 'Барсукова', 'Татьяна', 'Владимировна', 'barsukova.tv@mail.ru', 'tB9kL2');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (11, 3, 'Головин', 'Михаил', 'Олегович', 'golovin.mo@gmail.com', 'gH6xP4');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (12, 3, 'Долгова', 'Елена', 'Викторовна', 'dolgova.ev@yandex.ru', 'eD8sR1');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (13, 3, 'Еремин', 'Артём', 'Павлович', 'eremin.ap@tutanota.com', 'aE4nM7');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (14, 3, 'Журавлева', 'Алина', 'Сергеевна', 'zhuravleva.as@mail.com', 'zA9cF3');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (15, 3, 'Завьялов', 'Иван', 'Николаевич', 'zavyalov.in@yahoo.com', 'iV5rB2');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (16, 3, 'Исаева', 'Кристина', 'Романовна', 'isaeva.kr@outlook.com', 'kR7yT6');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (17, 1, 'Журавлева', 'Алина', 'Сергеевна', '1', '1');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (18, 2, 'Завьялов', 'Иван', 'Николаевич', '2', '2');
INSERT INTO public.users (id, role_id, surname, name, patronymic, login, password) VALUES (19, 3, 'Исаева', 'Кристина', 'Романовна', '3', '3');


--
-- TOC entry 4917 (class 0 OID 0)
-- Dependencies: 227
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_seq', 17, true);


--
-- TOC entry 4918 (class 0 OID 0)
-- Dependencies: 219
-- Name: manufacturers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.manufacturers_id_seq', 21, true);


--
-- TOC entry 4919 (class 0 OID 0)
-- Dependencies: 236
-- Name: order_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_items_id_seq', 46, true);


--
-- TOC entry 4920 (class 0 OID 0)
-- Dependencies: 233
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_id_seq', 20, true);


--
-- TOC entry 4921 (class 0 OID 0)
-- Dependencies: 234
-- Name: orders_recieve_code_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_recieve_code_seq', 1, false);


--
-- TOC entry 4922 (class 0 OID 0)
-- Dependencies: 221
-- Name: pickup_points_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pickup_points_id_seq', 36, true);


--
-- TOC entry 4923 (class 0 OID 0)
-- Dependencies: 231
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 30, true);


--
-- TOC entry 4924 (class 0 OID 0)
-- Dependencies: 215
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_seq', 3, true);


--
-- TOC entry 4925 (class 0 OID 0)
-- Dependencies: 223
-- Name: statuses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.statuses_id_seq', 3, true);


--
-- TOC entry 4926 (class 0 OID 0)
-- Dependencies: 217
-- Name: suppliers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.suppliers_id_seq', 6, true);


--
-- TOC entry 4927 (class 0 OID 0)
-- Dependencies: 225
-- Name: units_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.units_id_seq', 5, true);


--
-- TOC entry 4928 (class 0 OID 0)
-- Dependencies: 229
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 19, true);


--
-- TOC entry 4713 (class 2606 OID 19983)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- TOC entry 4705 (class 2606 OID 19947)
-- Name: manufacturers manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pkey PRIMARY KEY (id);


--
-- TOC entry 4723 (class 2606 OID 20062)
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id);


--
-- TOC entry 4721 (class 2606 OID 20040)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- TOC entry 4707 (class 2606 OID 19956)
-- Name: pickup_points pickup_points_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pickup_points
    ADD CONSTRAINT pickup_points_pkey PRIMARY KEY (id);


--
-- TOC entry 4719 (class 2606 OID 20011)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- TOC entry 4701 (class 2606 OID 19929)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- TOC entry 4709 (class 2606 OID 19965)
-- Name: statuses statuses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.statuses
    ADD CONSTRAINT statuses_pkey PRIMARY KEY (id);


--
-- TOC entry 4703 (class 2606 OID 19938)
-- Name: suppliers suppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pkey PRIMARY KEY (id);


--
-- TOC entry 4711 (class 2606 OID 19974)
-- Name: units units_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.units
    ADD CONSTRAINT units_pkey PRIMARY KEY (id);


--
-- TOC entry 4715 (class 2606 OID 19994)
-- Name: users users_login_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_login_key UNIQUE (login);


--
-- TOC entry 4717 (class 2606 OID 19992)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4732 (class 2606 OID 20063)
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4733 (class 2606 OID 20068)
-- Name: order_items order_items_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON UPDATE CASCADE;


--
-- TOC entry 4729 (class 2606 OID 20041)
-- Name: orders orders_pickup_point_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pickup_point_id_fkey FOREIGN KEY (pickup_point_id) REFERENCES public.pickup_points(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4730 (class 2606 OID 20051)
-- Name: orders orders_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_status_id_fkey FOREIGN KEY (status_id) REFERENCES public.statuses(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4731 (class 2606 OID 20046)
-- Name: orders orders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4725 (class 2606 OID 20027)
-- Name: products products_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4726 (class 2606 OID 20022)
-- Name: products products_manufacturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_manufacturer_id_fkey FOREIGN KEY (manufacturer_id) REFERENCES public.manufacturers(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4727 (class 2606 OID 20017)
-- Name: products products_supplier_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES public.suppliers(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4728 (class 2606 OID 20012)
-- Name: products products_unit_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_unit_id_fkey FOREIGN KEY (unit_id) REFERENCES public.units(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4724 (class 2606 OID 19995)
-- Name: users users_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(id) ON UPDATE CASCADE ON DELETE CASCADE;


-- Completed on 2026-05-31 14:14:34

--
-- PostgreSQL database dump complete
--

