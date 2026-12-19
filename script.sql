--
-- PostgreSQL database dump
--

\restrict Hs1mrrg3zdhOTa0P1vGRzmQMoqU9oKyLjG1rPfLsusFttbynEL4wBMCPirUpsc7

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-19 11:34:53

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
-- TOC entry 4 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: pg_database_owner
--

CREATE SCHEMA public;


ALTER SCHEMA public OWNER TO pg_database_owner;

--
-- TOC entry 5087 (class 0 OID 0)
-- Dependencies: 4
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: pg_database_owner
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 224 (class 1259 OID 25182)
-- Name: Category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Category" (
    id_podcategory integer NOT NULL,
    category character varying(100) NOT NULL,
    id_category integer NOT NULL
);


ALTER TABLE public."Category" OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 25152)
-- Name: Manufacturer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Manufacturer" (
    name character varying(50) NOT NULL,
    id_manufacturer integer NOT NULL
);


ALTER TABLE public."Manufacturer" OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 25255)
-- Name: Order_contents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Order_contents" (
    id_order_content integer NOT NULL,
    id_order integer NOT NULL,
    id_product integer NOT NULL,
    size numeric(3,1) NOT NULL,
    count integer NOT NULL,
    CONSTRAINT "Order_contents_count_check" CHECK ((count > 0))
);


ALTER TABLE public."Order_contents" OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 25242)
-- Name: Orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Orders" (
    id_order integer NOT NULL,
    date date NOT NULL,
    id_user integer NOT NULL
);


ALTER TABLE public."Orders" OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 25145)
-- Name: Podcategory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Podcategory" (
    id_podcategory integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public."Podcategory" OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 25195)
-- Name: Products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products" (
    id_category integer NOT NULL,
    img character varying(100),
    name character varying(150) NOT NULL,
    id_product integer NOT NULL,
    id_manufacturer integer NOT NULL,
    description text,
    sostav text,
    price numeric(10,2) NOT NULL
);


ALTER TABLE public."Products" OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 25138)
-- Name: Role; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Role" (
    name character varying(50) NOT NULL,
    id_role integer NOT NULL
);


ALTER TABLE public."Role" OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 25159)
-- Name: Size; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Size" (
    size numeric(3,1) NOT NULL
);


ALTER TABLE public."Size" OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 25217)
-- Name: Stock_Items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Stock_Items" (
    id_stock_items integer NOT NULL,
    id_product integer NOT NULL,
    id_manufacturer integer NOT NULL,
    size numeric(3,1) NOT NULL,
    available_quantity integer NOT NULL
);


ALTER TABLE public."Stock_Items" OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 25165)
-- Name: Users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Users" (
    id_user integer NOT NULL,
    surname character varying(50) NOT NULL,
    name character varying(50) NOT NULL,
    patronymic character varying(50),
    login character varying(50) NOT NULL,
    id_role integer NOT NULL
);


ALTER TABLE public."Users" OWNER TO postgres;

--
-- TOC entry 5077 (class 0 OID 25182)
-- Dependencies: 224
-- Data for Name: Category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Category" (id_podcategory, category, id_category) VALUES (1, 'Детская обувь Кроссовки', 1);
INSERT INTO public."Category" (id_podcategory, category, id_category) VALUES (1, 'Детская обувь Сапоги', 2);
INSERT INTO public."Category" (id_podcategory, category, id_category) VALUES (1, 'Детская обувь Босоножки', 3);
INSERT INTO public."Category" (id_podcategory, category, id_category) VALUES (1, 'Детская обувь Туфли', 4);
INSERT INTO public."Category" (id_podcategory, category, id_category) VALUES (2, 'Женская обувь Сапоги', 5);
INSERT INTO public."Category" (id_podcategory, category, id_category) VALUES (2, 'Женская обувь Босоножки', 6);
INSERT INTO public."Category" (id_podcategory, category, id_category) VALUES (2, 'Женская обувь Туфли', 7);
INSERT INTO public."Category" (id_podcategory, category, id_category) VALUES (2, 'Женская обувь Кроссовки', 8);
INSERT INTO public."Category" (id_podcategory, category, id_category) VALUES (3, 'Мужская обувь Кроссовки', 9);
INSERT INTO public."Category" (id_podcategory, category, id_category) VALUES (3, 'Мужская обувь Туфли', 10);
INSERT INTO public."Category" (id_podcategory, category, id_category) VALUES (3, 'Мужская обувь Ботинки', 11);


--
-- TOC entry 5074 (class 0 OID 25152)
-- Dependencies: 221
-- Data for Name: Manufacturer; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Малыш-Спорт', 1);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Здоровый шаг', 2);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Барбари', 3);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Стиль и комфорт', 4);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Твой комфорт', 5);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Топ-Топ', 6);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Кожевенные традиции', 7);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Модный силуэт', 8);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Азимут', 9);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Весна', 10);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Карапуз', 11);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Берестов', 12);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Северята', 13);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Маленький франт', 14);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Тёплые ножки', 15);
INSERT INTO public."Manufacturer" (name, id_manufacturer) VALUES ('Лапушка', 16);


--
-- TOC entry 5081 (class 0 OID 25255)
-- Dependencies: 228
-- Data for Name: Order_contents; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (1, 1, 1, 20.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (2, 1, 7, 22.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (3, 2, 10, 36.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (4, 2, 13, 38.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (5, 3, 12, 37.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (6, 3, 20, 37.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (7, 3, 22, 35.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (8, 4, 28, 38.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (9, 4, 16, 38.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (10, 4, 15, 39.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (11, 4, 21, 36.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (12, 4, 11, 39.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (13, 5, 25, 41.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (14, 5, 29, 41.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (15, 5, 24, 39.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (16, 6, 26, 40.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (17, 6, 30, 42.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (18, 6, 31, 41.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (19, 7, 6, 18.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (20, 7, 1, 21.0, 2);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (21, 7, 8, 28.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (22, 8, 28, 44.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (23, 8, 24, 40.0, 3);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (24, 8, 23, 43.0, 2);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (25, 9, 2, 33.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (26, 9, 5, 22.0, 2);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (27, 10, 18, 35.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (28, 10, 15, 37.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (29, 10, 16, 36.0, 1);
INSERT INTO public."Order_contents" (id_order_content, id_order, id_product, size, count) VALUES (30, 10, 21, 35.0, 2);


--
-- TOC entry 5080 (class 0 OID 25242)
-- Dependencies: 227
-- Data for Name: Orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Orders" (id_order, date, id_user) VALUES (1, '2026-04-02', 3);
INSERT INTO public."Orders" (id_order, date, id_user) VALUES (2, '2026-04-05', 17);
INSERT INTO public."Orders" (id_order, date, id_user) VALUES (3, '2026-04-08', 7);
INSERT INTO public."Orders" (id_order, date, id_user) VALUES (4, '2026-04-12', 15);
INSERT INTO public."Orders" (id_order, date, id_user) VALUES (5, '2026-04-18', 12);
INSERT INTO public."Orders" (id_order, date, id_user) VALUES (6, '2026-04-22', 9);
INSERT INTO public."Orders" (id_order, date, id_user) VALUES (7, '2026-04-25', 14);
INSERT INTO public."Orders" (id_order, date, id_user) VALUES (8, '2026-04-28', 20);
INSERT INTO public."Orders" (id_order, date, id_user) VALUES (9, '2026-05-05', 5);
INSERT INTO public."Orders" (id_order, date, id_user) VALUES (10, '2026-05-08', 17);


--
-- TOC entry 5073 (class 0 OID 25145)
-- Dependencies: 220
-- Data for Name: Podcategory; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Podcategory" (id_podcategory, name) VALUES (1, 'Детская');
INSERT INTO public."Podcategory" (id_podcategory, name) VALUES (2, 'Женская');
INSERT INTO public."Podcategory" (id_podcategory, name) VALUES (3, 'Мужская');


--
-- TOC entry 5078 (class 0 OID 25195)
-- Dependencies: 225
-- Data for Name: Products; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (1, 'IMG_KS_195217.png', 'Кроссовки детские «Звёздочка» экокожа', 1, 1, 'Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск', 'Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ', 2190.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (1, 'IMG_KS_195213.png', 'Кроссовки детские «Гонщик» экокожа', 2, 6, 'Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — термопластичная резина (ТЭП)', 2490.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (1, 'IMG_KS_195222.png', 'Кроссовки детские «Радуга» экокожа перфорированная', 3, 13, 'Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда', 'Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА', 1990.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (2, 'IMG_KB_185501.png', 'Сапожки детские «Снежинка» зимние на меху', 4, 15, 'Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск', 'Верх — экокожа морозостойкая, утеплитель — искусственный мех (акрил 70%, полиэстер 30%), подкладка — флис, подошва — термоэластопласт (ТЭП)', 3490.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (2, 'IMG_KB_164816.png', 'Сапожки детские «Медвежонок» демисезонные непромокаемые', 5, 13, 'Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск', 'Верх — плащёвая ткань с водоотталкивающей пропиткой (полиэстер 100%), отделка — экокожа, подкладка — микрофибра, мембрана — AirTex, подошва — резина', 3190.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (2, 'IMG_KB_164811.png', 'Сапожки детские «Принцесса» кожаные', 6, 10, 'Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула', 'Верх — натуральная кожа (КРС), подкладка — шерсть натуральная (70%), байка (30%), стелька — войлочная, подошва — полиуретан', 4290.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (3, 'IMG_KSd_195207.png', 'Сандалии детские «Пчёлка» ортопедические летние', 7, 2, 'Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж', 'Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором (латекс + пробка), подошва — каучук', 2790.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (3, 'IMG_KSd_185508.png', 'Сандалии детские «Морячок» текстильные с фиксатором', 8, 11, 'Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар', 'Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая', 1690.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (4, 'IMG_KSho_185512.png', 'Туфли детские «Бантик» лаковые праздничные', 9, 14, 'Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва', 'Верх — искусственная лаковая кожа (ПВХ), носок усиленный — термопластичный полиуретан, подкладка — кожа искусственная дышащая, стелька — анатомическая с амортизацией, подошва — полиуретан', 2390.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (5, 'IMG_WB_170905.png', 'Сапоги зимние натуральная кожа', 10, 3, 'Сапоги женские зимние, нескользящая, устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина', 25000.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (5, 'IMG_WB_170859.png', 'Сапоги осенние натуральная кожа', 11, 3, 'Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР', 15000.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (5, 'IMG_WB_170906.png', 'Сапоги трубы демисезонные замшевые', 12, 5, 'Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль', 'Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина', 17000.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (6, 'IMG_WSd_174332.png', 'Босоножки «Песчаный берег» коричневые', 13, 4, 'Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа', 7500.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (6, 'IMG_WSd_185156.png', 'Женские босоножки «Черный кофе» со скульптурным каблуком', 14, 7, 'Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва гарантируют комфорт. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — кожа собственного производств, подкладка — кожа; подошва: резина', 5600.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (6, 'IMG_WSd_185551.png', 'Босоножки женские «Летний бриз»', 15, 8, 'Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома', 'Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа', 7130.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (7, 'IMG_WSho_174409.png', 'Демисезонные туфли натуральная кожа', 16, 8, 'Комфортные лаконичные лодочки, классический дизайна с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома', 'Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина', 12340.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (7, 'IMG_WSho_185202.png', 'Туфли женские натуральная кожа с металлическими вставками', 17, 7, 'Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — натуральная телячьей кожа, металлическая пряжка, подкладка и стелька— натуральная овечья кожа, подошва — резина', 7757.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (7, 'IMG_WSho_185545.png', 'Туфли классические лодочки натуральная кожа', 18, 4, 'Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит', 7550.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (8, 'IMG_WS_174110.png', 'Кроссовки белые с оранжевым и красным', 19, 6, 'Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина', 9450.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (8, 'IMG_WS_185528.png', 'Кроссовки летние кожаные', 20, 6, 'Уверенность на каждом шагу. Материал обеспечивает долговечность и комфорт при носке. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик', 8565.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (8, 'IMG_WS_185535.png', 'Кроссовки кожаные', 21, 4, 'Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан', 8765.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (8, 'IMG_WS_185538.png', 'Кроссовки «Стиль и комфорт»', 22, 4, 'Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ', 7795.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (9, 'IMG_MS_185531.png', 'Кроссовки для бега «Драйв»', 23, 9, 'Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург', 'Верх —  сетка, подкладка — текстиль, подошва —  резина', 6550.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (9, 'IMG_MS_185532.png', 'Кроссовки «Азимут Бег» ', 24, 9, 'Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург', 'Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', 7890.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (9, 'IMG_MS_185533.png', 'Кроссовки', 25, 6, 'Кроссовки для мужчин, идеальное сочетание стиля и комфорта. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', 9567.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (10, 'IMG_MSho_190514.png', 'Черные туфли в классическом стиле — база для деловых образов', 26, 3, 'Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина', 24569.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (10, 'IMG_MSho_190518.png', 'Туфли мужские светлые классика демисезонные', 27, 12, 'Туфли на низком каблуке кожаные', 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП', 10155.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (10, 'IMG_MSho_191612.png', 'Туфли из натуральной кожи', 28, 12, 'Модель выполнена из натуральной кожи, на резиновой подошве, поддеживает классический и деловой стиль образов. Производитель: Дом обуви «Берестов», г. Москва', 'Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина', 25625.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (11, 'IMG_MB_174349.png', 'Ботинки мужские демисезонные', 29, 3, 'Ботинки из натуральной кожи темно-коричневого и черного цвета на шнурках. Производитель: Дом обуви «Берестов», г. Москва', 'Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал', 21500.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (11, 'IMG_MB_191200.png', 'Ботинки черные из натуральной кожи', 30, 7, 'Ботинки представляют баланс традиций и современности. Выполнены из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит', 14567.00);
INSERT INTO public."Products" (id_category, img, name, id_product, id_manufacturer, description, sostav, price) VALUES (11, 'IMG_MB_191205.png', 'Ботинки зимние классические', 31, 3, 'Выбор на каждый день — натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП', 15670.00);


--
-- TOC entry 5072 (class 0 OID 25138)
-- Dependencies: 219
-- Data for Name: Role; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Role" (name, id_role) VALUES ('Администратор', 1);
INSERT INTO public."Role" (name, id_role) VALUES ('Менеджер', 2);
INSERT INTO public."Role" (name, id_role) VALUES ('Авторизованный пользователь', 3);


--
-- TOC entry 5075 (class 0 OID 25159)
-- Dependencies: 222
-- Data for Name: Size; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Size" (size) VALUES (18.0);
INSERT INTO public."Size" (size) VALUES (19.0);
INSERT INTO public."Size" (size) VALUES (20.0);
INSERT INTO public."Size" (size) VALUES (21.0);
INSERT INTO public."Size" (size) VALUES (22.0);
INSERT INTO public."Size" (size) VALUES (23.0);
INSERT INTO public."Size" (size) VALUES (24.0);
INSERT INTO public."Size" (size) VALUES (25.0);
INSERT INTO public."Size" (size) VALUES (26.0);
INSERT INTO public."Size" (size) VALUES (27.0);
INSERT INTO public."Size" (size) VALUES (28.0);
INSERT INTO public."Size" (size) VALUES (29.0);
INSERT INTO public."Size" (size) VALUES (30.0);
INSERT INTO public."Size" (size) VALUES (31.0);
INSERT INTO public."Size" (size) VALUES (32.0);
INSERT INTO public."Size" (size) VALUES (33.0);
INSERT INTO public."Size" (size) VALUES (34.0);
INSERT INTO public."Size" (size) VALUES (35.0);
INSERT INTO public."Size" (size) VALUES (36.0);
INSERT INTO public."Size" (size) VALUES (36.5);
INSERT INTO public."Size" (size) VALUES (37.0);
INSERT INTO public."Size" (size) VALUES (37.5);
INSERT INTO public."Size" (size) VALUES (38.0);
INSERT INTO public."Size" (size) VALUES (38.5);
INSERT INTO public."Size" (size) VALUES (39.0);
INSERT INTO public."Size" (size) VALUES (39.5);
INSERT INTO public."Size" (size) VALUES (40.0);
INSERT INTO public."Size" (size) VALUES (40.5);
INSERT INTO public."Size" (size) VALUES (41.0);
INSERT INTO public."Size" (size) VALUES (41.5);
INSERT INTO public."Size" (size) VALUES (42.0);
INSERT INTO public."Size" (size) VALUES (42.5);
INSERT INTO public."Size" (size) VALUES (43.0);
INSERT INTO public."Size" (size) VALUES (44.0);
INSERT INTO public."Size" (size) VALUES (45.0);


--
-- TOC entry 5079 (class 0 OID 25217)
-- Dependencies: 226
-- Data for Name: Stock_Items; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (1, 1, 1, 20.0, 20);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (2, 1, 1, 21.0, 20);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (3, 1, 1, 22.0, 20);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (4, 1, 1, 23.0, 20);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (5, 1, 1, 24.0, 20);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (6, 1, 1, 25.0, 20);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (7, 2, 6, 33.0, 2);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (8, 2, 6, 34.0, 2);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (9, 3, 13, 19.0, 30);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (10, 3, 13, 20.0, 30);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (11, 4, 15, 19.0, 15);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (12, 4, 15, 20.0, 15);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (13, 5, 13, 21.0, 5);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (14, 5, 13, 22.0, 5);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (15, 5, 13, 23.0, 5);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (16, 6, 10, 18.0, 4);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (17, 6, 10, 19.0, 4);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (18, 6, 10, 20.0, 4);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (19, 7, 2, 21.0, 4);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (20, 7, 2, 22.0, 4);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (21, 7, 2, 23.0, 4);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (22, 7, 2, 24.0, 4);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (23, 8, 11, 27.0, 7);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (24, 8, 11, 28.0, 7);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (25, 8, 11, 29.0, 7);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (26, 8, 11, 30.0, 7);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (27, 9, 14, 18.0, 7);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (28, 9, 14, 19.0, 7);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (29, 9, 14, 20.0, 7);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (30, 10, 3, 36.0, 12);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (31, 10, 3, 37.0, 12);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (32, 11, 3, 39.0, 2);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (33, 11, 3, 40.0, 2);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (34, 12, 5, 37.0, 5);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (35, 12, 5, 39.0, 5);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (36, 12, 5, 40.0, 5);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (37, 13, 4, 36.0, 10);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (38, 13, 4, 37.0, 10);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (39, 13, 4, 38.0, 10);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (40, 13, 4, 39.0, 10);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (41, 13, 4, 40.0, 10);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (42, 14, 7, 35.0, 3);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (43, 15, 8, 37.0, 23);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (44, 15, 8, 39.0, 23);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (45, 15, 8, 40.0, 23);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (46, 16, 8, 36.0, 25);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (47, 16, 8, 37.0, 25);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (48, 16, 8, 38.0, 25);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (49, 17, 7, 36.0, 4);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (50, 17, 7, 38.0, 4);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (51, 17, 7, 39.0, 4);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (52, 17, 7, 40.0, 4);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (53, 18, 4, 35.0, 9);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (54, 18, 4, 38.0, 9);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (55, 19, 6, 35.0, 2);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (56, 19, 6, 36.0, 2);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (57, 20, 6, 37.0, 5);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (58, 20, 6, 37.5, 5);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (59, 20, 6, 38.0, 5);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (60, 20, 6, 38.5, 5);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (61, 21, 4, 35.0, 16);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (62, 21, 4, 36.0, 16);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (63, 21, 4, 38.0, 16);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (64, 21, 4, 39.0, 16);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (65, 22, 4, 35.0, 3);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (66, 22, 4, 38.0, 3);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (67, 23, 9, 41.5, 18);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (68, 23, 9, 42.0, 18);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (69, 23, 9, 42.5, 18);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (70, 23, 9, 43.0, 18);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (71, 24, 9, 38.0, 50);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (72, 24, 9, 38.5, 50);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (73, 24, 9, 39.0, 50);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (74, 24, 9, 39.5, 50);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (75, 24, 9, 40.0, 50);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (76, 24, 9, 41.0, 50);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (77, 25, 6, 41.0, 3);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (78, 25, 6, 42.0, 3);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (79, 25, 6, 44.0, 3);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (80, 26, 3, 40.0, 23);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (81, 26, 3, 41.0, 23);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (82, 26, 3, 43.0, 23);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (83, 27, 12, 42.0, 15);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (84, 27, 12, 43.0, 15);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (85, 27, 12, 44.0, 15);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (86, 28, 12, 44.0, 3);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (87, 29, 3, 41.0, 1);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (88, 29, 3, 42.0, 1);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (89, 30, 7, 42.0, 20);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (90, 30, 7, 43.0, 20);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (91, 31, 3, 41.0, 30);
INSERT INTO public."Stock_Items" (id_stock_items, id_product, id_manufacturer, size, available_quantity) VALUES (92, 31, 7, 42.0, 30);


--
-- TOC entry 5076 (class 0 OID 25165)
-- Dependencies: 223
-- Data for Name: Users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (1, 'Иванов', 'Иван', 'Сергеевич', 'isivanov', 1);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (2, 'Петров', 'Пётр', 'Алексеевич', 'papetrov', 2);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (3, 'Сидорова', 'Анна', 'Дмитриевна', 'asidorova', 3);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (4, 'Кузнецова', 'Екатерина', 'Андреевна', 'ekuznetsova', 2);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (5, 'Смирнов', 'Дмитрий', 'Владимирович', 'dsmirnov', 3);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (6, 'Попов', 'Алексей', 'Николаевич', 'apopov', 1);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (7, 'Васильева', 'Ольга', 'Игоревна', 'ovasileva', 3);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (8, 'Соколов', 'Павел', 'Викторович', 'psokolov', 2);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (9, 'Михайлова', 'Татьяна', 'Юрьевна', 'tmikhailova', 3);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (10, 'Новикова', 'Наталья', 'Сергеевна', 'nnovikova', 2);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (11, 'Фёдоров', 'Андрей', 'Максимович', 'afedorov', 1);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (12, 'Морозов', 'Сергей', 'Павлович', 'smorozov', 3);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (13, 'Волкова', 'Юлия', 'Александровна', 'jvolkova', 2);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (14, 'Алексеев', 'Артём', 'Евгеньевич', 'aalekseev', 3);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (15, 'Лебедева', 'Ирина', 'Владимировна', 'ilebedeva', 3);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (16, 'Егоров', 'Никита', 'Денисович', 'negorov', 2);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (17, 'Павлова', 'Елена', 'Петровна', 'epavlova', 3);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (18, 'Козлов', 'Роман', 'Олегович', 'rkozlov', 1);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (19, 'Степанова', 'Виктория', 'Романовна', 'vstepanova', 2);
INSERT INTO public."Users" (id_user, surname, name, patronymic, login, id_role) VALUES (20, 'Николаев', 'Владимир', 'Иванович', 'vnikolaev', 3);


--
-- TOC entry 4905 (class 2606 OID 25189)
-- Name: Category Category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Category"
    ADD CONSTRAINT "Category_pkey" PRIMARY KEY (id_category);


--
-- TOC entry 4897 (class 2606 OID 25158)
-- Name: Manufacturer Manufacturer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Manufacturer"
    ADD CONSTRAINT "Manufacturer_pkey" PRIMARY KEY (id_manufacturer);


--
-- TOC entry 4913 (class 2606 OID 25265)
-- Name: Order_contents Order_contents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Order_contents"
    ADD CONSTRAINT "Order_contents_pkey" PRIMARY KEY (id_order_content);


--
-- TOC entry 4911 (class 2606 OID 25249)
-- Name: Orders Orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Orders"
    ADD CONSTRAINT "Orders_pkey" PRIMARY KEY (id_order);


--
-- TOC entry 4895 (class 2606 OID 25151)
-- Name: Podcategory Podcategory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Podcategory"
    ADD CONSTRAINT "Podcategory_pkey" PRIMARY KEY (id_podcategory);


--
-- TOC entry 4907 (class 2606 OID 25206)
-- Name: Products Products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_pkey" PRIMARY KEY (id_product);


--
-- TOC entry 4893 (class 2606 OID 25144)
-- Name: Role Role_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Role"
    ADD CONSTRAINT "Role_pkey" PRIMARY KEY (id_role);


--
-- TOC entry 4899 (class 2606 OID 25164)
-- Name: Size Size_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Size"
    ADD CONSTRAINT "Size_pkey" PRIMARY KEY (size);


--
-- TOC entry 4909 (class 2606 OID 25226)
-- Name: Stock_Items Stock_Items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Stock_Items"
    ADD CONSTRAINT "Stock_Items_pkey" PRIMARY KEY (id_stock_items);


--
-- TOC entry 4901 (class 2606 OID 25176)
-- Name: Users Users_login_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "Users_login_key" UNIQUE (login);


--
-- TOC entry 4903 (class 2606 OID 25174)
-- Name: Users Users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "Users_pkey" PRIMARY KEY (id_user);


--
-- TOC entry 4915 (class 2606 OID 25190)
-- Name: Category Category_id_podcategory_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Category"
    ADD CONSTRAINT "Category_id_podcategory_fkey" FOREIGN KEY (id_podcategory) REFERENCES public."Podcategory"(id_podcategory);


--
-- TOC entry 4922 (class 2606 OID 25266)
-- Name: Order_contents Order_contents_id_order_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Order_contents"
    ADD CONSTRAINT "Order_contents_id_order_fkey" FOREIGN KEY (id_order) REFERENCES public."Orders"(id_order);


--
-- TOC entry 4923 (class 2606 OID 25271)
-- Name: Order_contents Order_contents_id_product_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Order_contents"
    ADD CONSTRAINT "Order_contents_id_product_fkey" FOREIGN KEY (id_product) REFERENCES public."Products"(id_product);


--
-- TOC entry 4924 (class 2606 OID 25276)
-- Name: Order_contents Order_contents_size_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Order_contents"
    ADD CONSTRAINT "Order_contents_size_fkey" FOREIGN KEY (size) REFERENCES public."Size"(size);


--
-- TOC entry 4921 (class 2606 OID 25250)
-- Name: Orders Orders_id_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Orders"
    ADD CONSTRAINT "Orders_id_user_fkey" FOREIGN KEY (id_user) REFERENCES public."Users"(id_user);


--
-- TOC entry 4916 (class 2606 OID 25207)
-- Name: Products Products_id_category_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_id_category_fkey" FOREIGN KEY (id_category) REFERENCES public."Category"(id_category);


--
-- TOC entry 4917 (class 2606 OID 25212)
-- Name: Products Products_id_manufacturer_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_id_manufacturer_fkey" FOREIGN KEY (id_manufacturer) REFERENCES public."Manufacturer"(id_manufacturer);


--
-- TOC entry 4918 (class 2606 OID 25232)
-- Name: Stock_Items Stock_Items_id_manufacturer_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Stock_Items"
    ADD CONSTRAINT "Stock_Items_id_manufacturer_fkey" FOREIGN KEY (id_manufacturer) REFERENCES public."Manufacturer"(id_manufacturer);


--
-- TOC entry 4919 (class 2606 OID 25227)
-- Name: Stock_Items Stock_Items_id_product_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Stock_Items"
    ADD CONSTRAINT "Stock_Items_id_product_fkey" FOREIGN KEY (id_product) REFERENCES public."Products"(id_product);


--
-- TOC entry 4920 (class 2606 OID 25237)
-- Name: Stock_Items Stock_Items_size_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Stock_Items"
    ADD CONSTRAINT "Stock_Items_size_fkey" FOREIGN KEY (size) REFERENCES public."Size"(size);


--
-- TOC entry 4914 (class 2606 OID 25177)
-- Name: Users Users_id_role_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "Users_id_role_fkey" FOREIGN KEY (id_role) REFERENCES public."Role"(id_role);


-- Completed on 2026-12-19 11:34:53

--
-- PostgreSQL database dump complete
--

\unrestrict Hs1mrrg3zdhOTa0P1vGRzmQMoqU9oKyLjG1rPfLsusFttbynEL4wBMCPirUpsc7

