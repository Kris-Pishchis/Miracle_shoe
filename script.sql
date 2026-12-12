--
-- PostgreSQL database dump
--

\restrict OoeGU4EAFa3BukFhZ8hpN0J3lcpkzgK9aaaoA2lw6fj6UkSirJYgbwPr4LJ1hez

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-12 18:31:39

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
-- TOC entry 240 (class 1255 OID 49912)
-- Name: get_order_count(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_order_count(user_code integer) RETURNS integer
    LANGUAGE plpgsql
    AS $$
declare
	order_count integer; 
begin
   select count(*) 
   into order_count
   from public."Order_import"
   where user_id = user_code;
   
   return order_count;
end; 
$$;


ALTER FUNCTION public.get_order_count(user_code integer) OWNER TO postgres;

--
-- TOC entry 239 (class 1255 OID 49911)
-- Name: get_user(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_user(rule_id_user integer) RETURNS TABLE(family_user character varying, name_user character varying, father_user character varying)
    LANGUAGE plpgsql
    AS $$
begin
    return query select
        u.family,
        u.name,
        u.father
    from
        public."User" u
    where
        u.rule_id = rule_id_user;
END; $$;


ALTER FUNCTION public.get_user(rule_id_user integer) OWNER TO postgres;

--
-- TOC entry 238 (class 1255 OID 49910)
-- Name: get_user(character varying); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_user(login_user character varying) RETURNS TABLE(family character varying, name character varying, father character varying, login character varying)
    LANGUAGE plpgsql
    AS $$
begin
    return query select
        u.family,
        u.name,
        u.father,
        u.login
    from
        public."User" u
    where
        u.login = login_user;
END; $$;


ALTER FUNCTION public.get_user(login_user character varying) OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 227 (class 1259 OID 41585)
-- Name: Category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Category" (
    id integer NOT NULL,
    name character varying(150) NOT NULL
);


ALTER TABLE public."Category" OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 41584)
-- Name: Category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public."Category" ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."Category_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 233 (class 1259 OID 41634)
-- Name: Order_import; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Order_import" (
    id integer NOT NULL,
    data date,
    user_id integer
);


ALTER TABLE public."Order_import" OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 41633)
-- Name: Order_import_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public."Order_import" ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."Order_import_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 231 (class 1259 OID 41606)
-- Name: Product_import; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Product_import" (
    id integer CONSTRAINT "Priduct_import_id_not_null" NOT NULL,
    under_category_id integer CONSTRAINT "Priduct_import_under_category_id_not_null" NOT NULL,
    image character varying(150) CONSTRAINT "Priduct_import_image_not_null" NOT NULL,
    name character varying(150) CONSTRAINT "Priduct_import_name_not_null" NOT NULL,
    prodaction_id integer CONSTRAINT "Priduct_import_prodaction_id_not_null" NOT NULL,
    discription text CONSTRAINT "Priduct_import_discription_not_null" NOT NULL,
    sostav text CONSTRAINT "Priduct_import_sostav_not_null" NOT NULL,
    price numeric(10,2) CONSTRAINT "Priduct_import_price_not_null" NOT NULL
);


ALTER TABLE public."Product_import" OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 41605)
-- Name: Priduct_import_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public."Product_import" ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."Priduct_import_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 225 (class 1259 OID 41577)
-- Name: Prodaction; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Prodaction" (
    id integer NOT NULL,
    name character varying(150) NOT NULL
);


ALTER TABLE public."Prodaction" OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 41576)
-- Name: Prodaction_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public."Prodaction" ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."Prodaction_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 235 (class 1259 OID 41641)
-- Name: Produts_in_order; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Produts_in_order" (
    id integer NOT NULL,
    order_id integer,
    product_id integer,
    size_id numeric(3,1),
    count integer,
    price numeric(10,2)
);


ALTER TABLE public."Produts_in_order" OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 41640)
-- Name: Produts_in_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public."Produts_in_order" ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."Produts_in_order_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 220 (class 1259 OID 41548)
-- Name: Rule_user; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Rule_user" (
    id integer NOT NULL,
    name character varying(150) NOT NULL
);


ALTER TABLE public."Rule_user" OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 41547)
-- Name: Rule_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public."Rule_user" ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."Rule_user_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 223 (class 1259 OID 41570)
-- Name: Size_import; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Size_import" (
    size_name numeric(3,1) NOT NULL
);


ALTER TABLE public."Size_import" OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 41666)
-- Name: Stock_items_import; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Stock_items_import" (
    id integer NOT NULL,
    product_id integer,
    size_id numeric(3,1),
    count integer
);


ALTER TABLE public."Stock_items_import" OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 41665)
-- Name: Stock_items_import_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public."Stock_items_import" ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."Stock_items_import_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 229 (class 1259 OID 41593)
-- Name: Under_category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Under_category" (
    id integer CONSTRAINT under_category_id_not_null NOT NULL,
    category_id integer,
    name character varying(150)
);


ALTER TABLE public."Under_category" OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 41556)
-- Name: User; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."User" (
    id integer NOT NULL,
    family character varying(150),
    name character varying(150),
    father character varying(150),
    login character varying(150),
    rule_id integer
);


ALTER TABLE public."User" OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 41555)
-- Name: User_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public."User" ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."User_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 228 (class 1259 OID 41592)
-- Name: under_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public."Under_category" ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.under_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 4997 (class 0 OID 41585)
-- Dependencies: 227
-- Data for Name: Category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Category" (id, name) OVERRIDING SYSTEM VALUE VALUES (1, 'Детская обувь');
INSERT INTO public."Category" (id, name) OVERRIDING SYSTEM VALUE VALUES (2, 'Женская обувь');
INSERT INTO public."Category" (id, name) OVERRIDING SYSTEM VALUE VALUES (3, 'Мужская обувь');


--
-- TOC entry 5003 (class 0 OID 41634)
-- Dependencies: 233
-- Data for Name: Order_import; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Order_import" (id, data, user_id) OVERRIDING SYSTEM VALUE VALUES (1, '2026-04-02', 3);
INSERT INTO public."Order_import" (id, data, user_id) OVERRIDING SYSTEM VALUE VALUES (2, '2026-04-05', 17);
INSERT INTO public."Order_import" (id, data, user_id) OVERRIDING SYSTEM VALUE VALUES (3, '2026-04-08', 7);
INSERT INTO public."Order_import" (id, data, user_id) OVERRIDING SYSTEM VALUE VALUES (4, '2026-04-12', 15);
INSERT INTO public."Order_import" (id, data, user_id) OVERRIDING SYSTEM VALUE VALUES (5, '2026-04-18', 12);
INSERT INTO public."Order_import" (id, data, user_id) OVERRIDING SYSTEM VALUE VALUES (6, '2026-04-22', 9);
INSERT INTO public."Order_import" (id, data, user_id) OVERRIDING SYSTEM VALUE VALUES (7, '2026-04-25', 14);
INSERT INTO public."Order_import" (id, data, user_id) OVERRIDING SYSTEM VALUE VALUES (8, '2026-04-28', 20);
INSERT INTO public."Order_import" (id, data, user_id) OVERRIDING SYSTEM VALUE VALUES (9, '2026-05-05', 5);
INSERT INTO public."Order_import" (id, data, user_id) OVERRIDING SYSTEM VALUE VALUES (10, '2026-05-08', 17);
INSERT INTO public."Order_import" (id, data, user_id) OVERRIDING SYSTEM VALUE VALUES (15, '2026-12-10', 3);


--
-- TOC entry 4995 (class 0 OID 41577)
-- Dependencies: 225
-- Data for Name: Prodaction; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (1, 'Малыш-Спорт');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (2, 'Топ-Топ');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (3, 'Лапушка');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (4, 'Тёплые ножки');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (5, 'Северята');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (6, 'Весна');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (7, 'Здоровый шаг');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (8, 'Карапуз');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (9, 'Маленький франт');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (10, 'Барбари');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (11, 'Твой комфорт');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (12, 'Стиль и комфорт');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (13, 'Кожевенные традиции');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (14, 'Модный силуэт');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (15, 'Азимут');
INSERT INTO public."Prodaction" (id, name) OVERRIDING SYSTEM VALUE VALUES (16, 'Берестов');


--
-- TOC entry 5001 (class 0 OID 41606)
-- Dependencies: 231
-- Data for Name: Product_import; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (1, 1, 'IMG_KS_195217.png', 'Кроссовки детские «Звёздочка» экокожа', 1, 'Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск', 'Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ', 2190.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (2, 1, 'IMG_KS_195213.png', 'Кроссовки детские «Гонщик» экокожа', 2, 'Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — термопластичная резина (ТЭП)', 2490.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (3, 1, 'IMG_KS_195222.png', 'Кроссовки детские «Радуга» экокожа перфорированная', 3, 'Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда', 'Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА', 1990.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (4, 2, 'IMG_KB_185501.png', 'Сапожки детские «Снежинка» зимние на меху', 4, 'Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск', 'Верх — экокожа морозостойкая, утеплитель — искусственный мех (акрил 70%, полиэстер 30%), подкладка — флис, подошва — термоэластопласт (ТЭП)', 3490.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (5, 2, 'IMG_KB_164816.png', 'Сапожки детские «Медвежонок» демисезонные непромокаемые', 5, 'Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск', 'Верх — плащёвая ткань с водоотталкивающей пропиткой (полиэстер 100%), отделка — экокожа, подкладка — микрофибра, мембрана — AirTex, подошва — резина', 3190.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (6, 2, 'IMG_KB_164811.png', 'Сапожки детские «Принцесса» кожаные', 6, 'Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула', 'Верх — натуральная кожа (КРС), подкладка — шерсть натуральная (70%), байка (30%), стелька — войлочная, подошва — полиуретан', 4290.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (7, 3, 'IMG_KSd_195207.png', 'Сандалии детские «Пчёлка» ортопедические летние', 7, 'Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж', 'Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором (латекс + пробка), подошва — каучук', 2790.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (8, 3, 'IMG_KSd_185508.png', 'Сандалии детские «Морячок» текстильные с фиксатором', 8, 'Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар', 'Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая', 1690.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (9, 4, 'IMG_KSho_185512.png', 'Туфли детские «Бантик» лаковые праздничные', 9, 'Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва', 'Верх — искусственная лаковая кожа (ПВХ), носок усиленный — термопластичный полиуретан, подкладка — кожа искусственная дышащая, стелька — анатомическая с амортизацией, подошва — полиуретан', 2390.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (10, 5, 'IMG_WB_170905.png', 'Сапоги зимние натуральная кожа', 10, 'Сапоги женские зимние, нескользящая, устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина', 25000.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (11, 5, 'IMG_WB_170859.png', 'Сапоги осенние натуральная кожа', 10, 'Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР', 15000.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (12, 5, 'IMG_WB_170906.png', 'Сапоги трубы демисезонные замшевые', 11, 'Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль', 'Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина', 17000.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (13, 6, 'IMG_WSd_174332.png', 'Босоножки «Песчаный берег» коричневые', 12, 'Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа', 7500.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (14, 6, 'IMG_WSd_185156.png', 'Женские босоножки «Черный кофе» со скульптурным каблуком', 13, 'Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва гарантируют комфорт. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — кожа собственного производств, подкладка — кожа; подошва: резина', 5600.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (15, 6, 'IMG_WSd_185551.png', 'Босоножки женские «Летний бриз»', 14, 'Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома', 'Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа', 7130.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (16, 7, 'IMG_WSho_174409.png', 'Демисезонные туфли натуральная кожа', 14, 'Комфортные лаконичные лодочки, классический дизайна с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома', 'Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина', 12340.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (17, 7, 'IMG_WSho_185202.png', 'Туфли женские натуральная кожа с металлическими вставками', 13, 'Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — натуральная телячьей кожа, металлическая пряжка, подкладка и стелька— натуральная овечья кожа, подошва — резина', 7757.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (18, 7, 'IMG_WSho_185545.png', 'Туфли классические лодочки натуральная кожа', 12, 'Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит', 7550.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (19, 8, 'IMG_WS_174110.png', 'Кроссовки белые с оранжевым и красным', 2, 'Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина', 9450.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (20, 8, 'IMG_WS_185528.png', 'Кроссовки летние кожаные', 2, 'Уверенность на каждом шагу. Материал обеспечивает долговечность и комфорт при носке. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик', 8565.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (21, 8, 'IMG_WS_185535.png', 'Кроссовки кожаные', 12, 'Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан', 8765.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (22, 8, 'IMG_WS_185538.png', 'Кроссовки «Стиль и комфорт»', 12, 'Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ', 7795.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (23, 9, 'IMG_MS_185531.png', 'Кроссовки для бега «Драйв»', 15, 'Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург', 'Верх —  сетка, подкладка — текстиль, подошва —  резина', 6550.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (24, 9, 'IMG_MS_185532.png', 'Кроссовки «Азимут Бег»', 15, 'Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург', 'Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', 7890.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (25, 9, 'IMG_MS_185533.png', 'Кроссовки', 2, 'Кроссовки для мужчин, идеальное сочетание стиля и комфорта. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', 9567.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (26, 10, 'IMG_MSho_190514.png', 'Черные туфли в классическом стиле — база для деловых образов', 10, 'Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина', 24569.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (27, 10, 'IMG_MSho_190518.png', 'Туфли мужские светлые классика демисезонные', 16, 'Туфли на низком каблуке кожаные', 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП', 10155.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (28, 10, 'IMG_MSho_191612.png', 'Туфли из натуральной кожи', 16, 'Модель выполнена из натуральной кожи, на резиновой подошве, поддеживает классический и деловой стиль образов. Производитель: Дом обуви «Берестов», г. Москва', 'Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина', 25625.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (29, 11, 'IMG_MB_174349.png', 'Ботинки мужские демисезонные', 10, 'Ботинки из натуральной кожи темно-коричневого и черного цвета на шнурках. Производитель: Дом обуви «Берестов», г. Москва', 'Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал', 21500.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (30, 11, 'IMG_MB_191200.png', 'Ботинки черные из натуральной кожи', 13, 'Ботинки представляют баланс традиций и современности. Выполнены из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит', 14567.00);
INSERT INTO public."Product_import" (id, under_category_id, image, name, prodaction_id, discription, sostav, price) OVERRIDING SYSTEM VALUE VALUES (31, 11, 'IMG_MB_191205.png', 'Ботинки зимние классические', 10, 'Выбор на каждый день — натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП', 15670.00);


--
-- TOC entry 5005 (class 0 OID 41641)
-- Dependencies: 235
-- Data for Name: Produts_in_order; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (1, 1, 1, 20.0, 1, 2190.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (2, 1, 7, 22.0, 1, 2790.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (3, 2, 10, 36.0, 1, 25000.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (4, 2, 13, 38.0, 1, 7500.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (5, 3, 12, 37.0, 1, 17000.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (6, 3, 20, 37.0, 1, 8565.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (7, 3, 22, 35.0, 1, 7795.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (8, 4, 17, 38.0, 1, 7757.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (9, 4, 16, 38.0, 1, 12340.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (10, 4, 15, 39.0, 1, 7130.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (11, 4, 21, 36.0, 1, 8765.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (12, 4, 11, 39.0, 1, 15000.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (13, 5, 25, 41.0, 1, 9567.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (14, 5, 29, 41.0, 1, 21500.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (15, 5, 24, 39.0, 1, 7890.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (16, 6, 26, 40.0, 1, 24569.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (17, 6, 30, 42.0, 1, 14567.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (18, 6, 31, 41.0, 1, 15670.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (19, 7, 6, 18.0, 1, 4290.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (20, 7, 1, 21.0, 2, 2190.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (21, 7, 8, 28.0, 1, 1690.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (22, 8, 28, 44.0, 1, 25625.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (23, 8, 24, 40.0, 3, 7890.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (24, 8, 23, 43.0, 2, 6550.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (25, 9, 2, 33.0, 1, 2490.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (26, 9, 5, 22.0, 2, 3190.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (27, 10, 18, 35.0, 1, 7550.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (28, 10, 15, 37.0, 1, 7130.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (29, 10, 16, 36.0, 1, 12340.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (30, 10, 21, 35.0, 2, 8765.00);
INSERT INTO public."Produts_in_order" (id, order_id, product_id, size_id, count, price) OVERRIDING SYSTEM VALUE VALUES (37, 15, 1, 21.0, 1, 1642.50);


--
-- TOC entry 4990 (class 0 OID 41548)
-- Dependencies: 220
-- Data for Name: Rule_user; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Rule_user" (id, name) OVERRIDING SYSTEM VALUE VALUES (1, 'Администратор');
INSERT INTO public."Rule_user" (id, name) OVERRIDING SYSTEM VALUE VALUES (2, 'Менеджер');
INSERT INTO public."Rule_user" (id, name) OVERRIDING SYSTEM VALUE VALUES (3, 'Авторизованный пользователь');


--
-- TOC entry 4993 (class 0 OID 41570)
-- Dependencies: 223
-- Data for Name: Size_import; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Size_import" (size_name) VALUES (18.0);
INSERT INTO public."Size_import" (size_name) VALUES (19.0);
INSERT INTO public."Size_import" (size_name) VALUES (20.0);
INSERT INTO public."Size_import" (size_name) VALUES (21.0);
INSERT INTO public."Size_import" (size_name) VALUES (22.0);
INSERT INTO public."Size_import" (size_name) VALUES (23.0);
INSERT INTO public."Size_import" (size_name) VALUES (24.0);
INSERT INTO public."Size_import" (size_name) VALUES (25.0);
INSERT INTO public."Size_import" (size_name) VALUES (26.0);
INSERT INTO public."Size_import" (size_name) VALUES (27.0);
INSERT INTO public."Size_import" (size_name) VALUES (28.0);
INSERT INTO public."Size_import" (size_name) VALUES (29.0);
INSERT INTO public."Size_import" (size_name) VALUES (30.0);
INSERT INTO public."Size_import" (size_name) VALUES (31.0);
INSERT INTO public."Size_import" (size_name) VALUES (32.0);
INSERT INTO public."Size_import" (size_name) VALUES (33.0);
INSERT INTO public."Size_import" (size_name) VALUES (34.0);
INSERT INTO public."Size_import" (size_name) VALUES (35.0);
INSERT INTO public."Size_import" (size_name) VALUES (36.0);
INSERT INTO public."Size_import" (size_name) VALUES (36.5);
INSERT INTO public."Size_import" (size_name) VALUES (37.0);
INSERT INTO public."Size_import" (size_name) VALUES (37.5);
INSERT INTO public."Size_import" (size_name) VALUES (38.0);
INSERT INTO public."Size_import" (size_name) VALUES (38.5);
INSERT INTO public."Size_import" (size_name) VALUES (39.0);
INSERT INTO public."Size_import" (size_name) VALUES (39.5);
INSERT INTO public."Size_import" (size_name) VALUES (40.0);
INSERT INTO public."Size_import" (size_name) VALUES (40.5);
INSERT INTO public."Size_import" (size_name) VALUES (41.0);
INSERT INTO public."Size_import" (size_name) VALUES (41.5);
INSERT INTO public."Size_import" (size_name) VALUES (42.0);
INSERT INTO public."Size_import" (size_name) VALUES (42.5);
INSERT INTO public."Size_import" (size_name) VALUES (43.0);
INSERT INTO public."Size_import" (size_name) VALUES (44.0);
INSERT INTO public."Size_import" (size_name) VALUES (45.0);


--
-- TOC entry 5007 (class 0 OID 41666)
-- Dependencies: 237
-- Data for Name: Stock_items_import; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (3, 1, 22.0, 20);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (4, 1, 23.0, 20);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (5, 1, 24.0, 20);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (6, 1, 25.0, 20);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (7, 2, 33.0, 2);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (8, 2, 34.0, 2);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (9, 3, 19.0, 30);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (10, 3, 20.0, 30);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (11, 4, 19.0, 15);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (12, 4, 20.0, 15);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (13, 5, 21.0, 5);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (14, 5, 22.0, 5);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (15, 5, 23.0, 5);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (16, 6, 18.0, 4);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (17, 6, 19.0, 4);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (18, 6, 20.0, 4);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (19, 7, 21.0, 4);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (20, 7, 22.0, 4);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (21, 7, 23.0, 4);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (22, 7, 24.0, 4);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (23, 8, 27.0, 7);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (24, 8, 28.0, 7);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (25, 8, 29.0, 7);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (26, 8, 30.0, 7);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (27, 9, 18.0, 7);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (28, 9, 19.0, 7);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (29, 9, 20.0, 7);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (30, 10, 36.0, 12);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (31, 10, 37.0, 12);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (32, 11, 39.0, 2);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (33, 11, 40.0, 2);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (34, 12, 37.0, 5);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (35, 12, 39.0, 5);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (36, 12, 40.0, 5);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (37, 13, 36.0, 10);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (38, 13, 37.0, 10);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (39, 13, 38.0, 10);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (40, 13, 39.0, 10);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (41, 13, 40.0, 10);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (42, 14, 35.0, 3);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (43, 15, 37.0, 23);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (44, 15, 39.0, 23);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (45, 15, 40.0, 23);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (46, 16, 36.0, 25);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (47, 16, 37.0, 25);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (48, 16, 38.0, 25);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (49, 17, 36.0, 4);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (50, 17, 38.0, 4);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (51, 17, 39.0, 4);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (52, 17, 40.0, 4);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (53, 18, 35.0, 9);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (54, 18, 38.0, 9);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (55, 19, 35.0, 2);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (56, 19, 36.0, 2);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (57, 20, 37.0, 5);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (58, 20, 37.5, 5);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (59, 20, 38.0, 5);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (60, 20, 38.5, 5);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (61, 21, 35.0, 16);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (62, 21, 36.0, 16);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (63, 21, 38.0, 16);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (64, 21, 39.0, 16);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (65, 22, 35.0, 3);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (66, 22, 38.0, 3);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (67, 23, 41.5, 18);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (68, 23, 42.0, 18);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (69, 23, 42.5, 18);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (70, 23, 43.0, 18);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (71, 24, 38.0, 50);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (72, 24, 38.5, 50);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (73, 24, 39.0, 50);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (74, 24, 39.5, 50);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (75, 24, 40.0, 50);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (76, 24, 41.0, 50);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (77, 25, 41.0, 3);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (78, 25, 42.0, 3);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (79, 25, 44.0, 3);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (80, 26, 40.0, 23);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (81, 26, 41.0, 23);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (82, 26, 43.0, 23);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (83, 27, 42.0, 15);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (84, 27, 43.0, 15);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (85, 27, 44.0, 15);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (86, 28, 44.0, 3);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (87, 29, 41.0, 1);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (88, 29, 42.0, 1);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (89, 30, 42.0, 20);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (90, 30, 43.0, 20);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (91, 31, 41.0, 30);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (92, 31, 42.0, 30);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (1, 1, 20.0, 20);
INSERT INTO public."Stock_items_import" (id, product_id, size_id, count) OVERRIDING SYSTEM VALUE VALUES (2, 1, 21.0, 20);


--
-- TOC entry 4999 (class 0 OID 41593)
-- Dependencies: 229
-- Data for Name: Under_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Under_category" (id, category_id, name) OVERRIDING SYSTEM VALUE VALUES (1, 1, 'Кроссовки');
INSERT INTO public."Under_category" (id, category_id, name) OVERRIDING SYSTEM VALUE VALUES (2, 1, 'Сапоги');
INSERT INTO public."Under_category" (id, category_id, name) OVERRIDING SYSTEM VALUE VALUES (3, 1, 'Босоножки');
INSERT INTO public."Under_category" (id, category_id, name) OVERRIDING SYSTEM VALUE VALUES (4, 1, 'Туфли');
INSERT INTO public."Under_category" (id, category_id, name) OVERRIDING SYSTEM VALUE VALUES (5, 2, 'Сапоги');
INSERT INTO public."Under_category" (id, category_id, name) OVERRIDING SYSTEM VALUE VALUES (6, 2, 'Босоножки');
INSERT INTO public."Under_category" (id, category_id, name) OVERRIDING SYSTEM VALUE VALUES (7, 2, 'Туфли');
INSERT INTO public."Under_category" (id, category_id, name) OVERRIDING SYSTEM VALUE VALUES (8, 2, 'Кроссовки');
INSERT INTO public."Under_category" (id, category_id, name) OVERRIDING SYSTEM VALUE VALUES (9, 3, 'Кроссовки');
INSERT INTO public."Under_category" (id, category_id, name) OVERRIDING SYSTEM VALUE VALUES (10, 3, 'Туфли');
INSERT INTO public."Under_category" (id, category_id, name) OVERRIDING SYSTEM VALUE VALUES (11, 3, 'Ботинки');


--
-- TOC entry 4992 (class 0 OID 41556)
-- Dependencies: 222
-- Data for Name: User; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (1, 'Иванов', 'Иван', 'Сергеевич', 'isivanov', 1);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (2, 'Петров', 'Пётр', 'Алексеевич', 'papetrov', 2);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (3, 'Сидорова', 'Анна', 'Дмитриевна', 'asidorova', 3);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (4, 'Кузнецова', 'Екатерина', 'Андреевна', 'ekuznetsova', 2);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (5, 'Смирнов', 'Дмитрий', 'Владимирович', 'dsmirnov', 3);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (6, 'Попов', 'Алексей', 'Николаевич', 'apopov', 1);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (7, 'Васильева', 'Ольга', 'Игоревна', 'ovasileva', 3);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (8, 'Соколов', 'Павел', 'Викторович', 'psokolov', 2);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (9, 'Михайлова', 'Татьяна', 'Юрьевна', 'tmikhailova', 3);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (10, 'Новикова', 'Наталья', 'Сергеевна', 'nnovikova', 2);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (11, 'Фёдоров', 'Андрей', 'Максимович', 'afedorov', 1);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (12, 'Морозов', 'Сергей', 'Павлович', 'smorozov', 3);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (13, 'Волкова', 'Юлия', 'Александровна', 'jvolkova', 2);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (14, 'Алексеев', 'Артём', 'Евгеньевич', 'aalekseev', 3);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (15, 'Лебедева', 'Ирина', 'Владимировна', 'ilebedeva', 3);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (16, 'Егоров', 'Никита', 'Денисович', 'negorov', 2);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (17, 'Павлова', 'Елена', 'Петровна', 'epavlova', 3);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (18, 'Козлов', 'Роман', 'Олегович', 'rkozlov', 1);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (19, 'Степанова', 'Виктория', 'Романовна', 'vstepanova', 2);
INSERT INTO public."User" (id, family, name, father, login, rule_id) OVERRIDING SYSTEM VALUE VALUES (20, 'Николаев', 'Владимир', 'Иванович', 'vnikolaev', 3);


--
-- TOC entry 5013 (class 0 OID 0)
-- Dependencies: 226
-- Name: Category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Category_id_seq"', 1, false);


--
-- TOC entry 5014 (class 0 OID 0)
-- Dependencies: 232
-- Name: Order_import_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Order_import_id_seq"', 15, true);


--
-- TOC entry 5015 (class 0 OID 0)
-- Dependencies: 230
-- Name: Priduct_import_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Priduct_import_id_seq"', 1, false);


--
-- TOC entry 5016 (class 0 OID 0)
-- Dependencies: 224
-- Name: Prodaction_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Prodaction_id_seq"', 1, false);


--
-- TOC entry 5017 (class 0 OID 0)
-- Dependencies: 234
-- Name: Produts_in_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Produts_in_order_id_seq"', 37, true);


--
-- TOC entry 5018 (class 0 OID 0)
-- Dependencies: 219
-- Name: Rule_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Rule_user_id_seq"', 1, false);


--
-- TOC entry 5019 (class 0 OID 0)
-- Dependencies: 236
-- Name: Stock_items_import_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Stock_items_import_id_seq"', 1, false);


--
-- TOC entry 5020 (class 0 OID 0)
-- Dependencies: 221
-- Name: User_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."User_id_seq"', 1, false);


--
-- TOC entry 5021 (class 0 OID 0)
-- Dependencies: 228
-- Name: under_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.under_category_id_seq', 1, false);


--
-- TOC entry 4812 (class 2606 OID 41591)
-- Name: Category Category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Category"
    ADD CONSTRAINT "Category_pkey" PRIMARY KEY (id);


--
-- TOC entry 4821 (class 2606 OID 41639)
-- Name: Order_import Order_import_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Order_import"
    ADD CONSTRAINT "Order_import_pkey" PRIMARY KEY (id);


--
-- TOC entry 4817 (class 2606 OID 41620)
-- Name: Product_import Priduct_import_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Product_import"
    ADD CONSTRAINT "Priduct_import_pkey" PRIMARY KEY (id);


--
-- TOC entry 4810 (class 2606 OID 41583)
-- Name: Prodaction Prodaction_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Prodaction"
    ADD CONSTRAINT "Prodaction_pkey" PRIMARY KEY (id);


--
-- TOC entry 4824 (class 2606 OID 41646)
-- Name: Produts_in_order Produts_in_order_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Produts_in_order"
    ADD CONSTRAINT "Produts_in_order_pkey" PRIMARY KEY (id);


--
-- TOC entry 4803 (class 2606 OID 41554)
-- Name: Rule_user Rule_user_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Rule_user"
    ADD CONSTRAINT "Rule_user_pkey" PRIMARY KEY (id);


--
-- TOC entry 4808 (class 2606 OID 41575)
-- Name: Size_import Size_import_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Size_import"
    ADD CONSTRAINT "Size_import_pkey" PRIMARY KEY (size_name);


--
-- TOC entry 4829 (class 2606 OID 41671)
-- Name: Stock_items_import Stock_items_import_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Stock_items_import"
    ADD CONSTRAINT "Stock_items_import_pkey" PRIMARY KEY (id);


--
-- TOC entry 4805 (class 2606 OID 41563)
-- Name: User User_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_pkey" PRIMARY KEY (id);


--
-- TOC entry 4815 (class 2606 OID 41598)
-- Name: Under_category under_category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Under_category"
    ADD CONSTRAINT under_category_pkey PRIMARY KEY (id);


--
-- TOC entry 4825 (class 1259 OID 41652)
-- Name: fki_fk_order_in_product; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_fk_order_in_product ON public."Produts_in_order" USING btree (order_id);


--
-- TOC entry 4826 (class 1259 OID 41658)
-- Name: fki_fk_product_in_order_products; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_fk_product_in_order_products ON public."Produts_in_order" USING btree (product_id);


--
-- TOC entry 4830 (class 1259 OID 41677)
-- Name: fki_fk_product_stock; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_fk_product_stock ON public."Stock_items_import" USING btree (product_id);


--
-- TOC entry 4818 (class 1259 OID 41632)
-- Name: fki_fk_production_product; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_fk_production_product ON public."Product_import" USING btree (prodaction_id);


--
-- TOC entry 4827 (class 1259 OID 41689)
-- Name: fki_fk_size_prod_in_ord; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_fk_size_prod_in_ord ON public."Produts_in_order" USING btree (size_id);


--
-- TOC entry 4831 (class 1259 OID 41695)
-- Name: fki_fk_size_stock; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_fk_size_stock ON public."Stock_items_import" USING btree (size_id);


--
-- TOC entry 4819 (class 1259 OID 41626)
-- Name: fki_fk_under_category_product; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_fk_under_category_product ON public."Product_import" USING btree (under_category_id);


--
-- TOC entry 4822 (class 1259 OID 41664)
-- Name: fki_fk_user_order; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_fk_user_order ON public."Order_import" USING btree (user_id);


--
-- TOC entry 4806 (class 1259 OID 41569)
-- Name: fki_fk_user_rule; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_fk_user_rule ON public."User" USING btree (rule_id);


--
-- TOC entry 4813 (class 1259 OID 41604)
-- Name: fki_k; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_k ON public."Under_category" USING btree (category_id);


--
-- TOC entry 4833 (class 2606 OID 41599)
-- Name: Under_category fk_category_under; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Under_category"
    ADD CONSTRAINT fk_category_under FOREIGN KEY (category_id) REFERENCES public."Category"(id) ON UPDATE CASCADE ON DELETE CASCADE NOT VALID;


--
-- TOC entry 4837 (class 2606 OID 41647)
-- Name: Produts_in_order fk_order_in_product; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Produts_in_order"
    ADD CONSTRAINT fk_order_in_product FOREIGN KEY (order_id) REFERENCES public."Order_import"(id) ON UPDATE CASCADE ON DELETE CASCADE NOT VALID;


--
-- TOC entry 4838 (class 2606 OID 41653)
-- Name: Produts_in_order fk_product_in_order_products; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Produts_in_order"
    ADD CONSTRAINT fk_product_in_order_products FOREIGN KEY (product_id) REFERENCES public."Product_import"(id) ON UPDATE CASCADE ON DELETE CASCADE NOT VALID;


--
-- TOC entry 4840 (class 2606 OID 41672)
-- Name: Stock_items_import fk_product_stock; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Stock_items_import"
    ADD CONSTRAINT fk_product_stock FOREIGN KEY (product_id) REFERENCES public."Product_import"(id) ON UPDATE CASCADE ON DELETE CASCADE NOT VALID;


--
-- TOC entry 4834 (class 2606 OID 41627)
-- Name: Product_import fk_production_product; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Product_import"
    ADD CONSTRAINT fk_production_product FOREIGN KEY (prodaction_id) REFERENCES public."Prodaction"(id) ON UPDATE CASCADE ON DELETE CASCADE NOT VALID;


--
-- TOC entry 4839 (class 2606 OID 41684)
-- Name: Produts_in_order fk_size_prod_in_ord; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Produts_in_order"
    ADD CONSTRAINT fk_size_prod_in_ord FOREIGN KEY (size_id) REFERENCES public."Size_import"(size_name) ON UPDATE CASCADE ON DELETE CASCADE NOT VALID;


--
-- TOC entry 4841 (class 2606 OID 41690)
-- Name: Stock_items_import fk_size_stock; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Stock_items_import"
    ADD CONSTRAINT fk_size_stock FOREIGN KEY (size_id) REFERENCES public."Size_import"(size_name) ON UPDATE CASCADE ON DELETE CASCADE NOT VALID;


--
-- TOC entry 4835 (class 2606 OID 41621)
-- Name: Product_import fk_under_category_product; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Product_import"
    ADD CONSTRAINT fk_under_category_product FOREIGN KEY (under_category_id) REFERENCES public."Under_category"(id) ON UPDATE CASCADE ON DELETE CASCADE NOT VALID;


--
-- TOC entry 4836 (class 2606 OID 41659)
-- Name: Order_import fk_user_order; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Order_import"
    ADD CONSTRAINT fk_user_order FOREIGN KEY (user_id) REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE NOT VALID;


--
-- TOC entry 4832 (class 2606 OID 41564)
-- Name: User fk_user_rule; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT fk_user_rule FOREIGN KEY (rule_id) REFERENCES public."Rule_user"(id) ON UPDATE CASCADE ON DELETE CASCADE NOT VALID;


-- Completed on 2026-12-12 18:31:40

--
-- PostgreSQL database dump complete
--

\unrestrict OoeGU4EAFa3BukFhZ8hpN0J3lcpkzgK9aaaoA2lw6fj6UkSirJYgbwPr4LJ1hez

