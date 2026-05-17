CREATE TABLE public.client (
    client_id integer NOT NULL,
    full_name character varying(100) NOT NULL,
    phone character varying(20) NOT NULL
);

CREATE TABLE public.employee (
    employee_id integer NOT NULL,
    full_name character varying(100) NOT NULL,
    "position" character varying(50) NOT NULL,
    phone character varying(20)
);

CREATE TABLE public.service (
    service_id integer NOT NULL,
    name character varying(100) NOT NULL,
    price numeric(10,2) NOT NULL
);

CREATE TABLE public.car (
    car_id integer NOT NULL,
    model character varying(50) NOT NULL,
    vin character varying(17) NOT NULL,
    license_plate character varying(15) NOT NULL,
    year integer,
    client_id integer NOT NULL,
    CONSTRAINT car_year_check CHECK ((year > 1900))
);

CREATE TABLE public.repair_order (
    order_id integer NOT NULL,
    order_date date NOT NULL,
    status character varying(20) NOT NULL,
    car_id integer NOT NULL,
    employee_id integer NOT NULL
);

CREATE TABLE public.order_details (
    detail_id integer NOT NULL,
    order_id integer NOT NULL,
    service_id integer NOT NULL,
    employee_id integer NOT NULL
);

CREATE TABLE public.service_price_audit (
    audit_id integer NOT NULL,
    service_id integer,
    old_price numeric(10,2),
    new_price numeric(10,2),
    change_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO public.client (client_id, full_name, phone) VALUES
(1, 'Иванов Иван Иванович', '+79001112233'),
(2, 'Петров Петр Петрович', '+79002223344'),
(3, 'Сидорова Анна Сергеевна', '+79003334455'),
(4, 'Кузнецов Алексей Николаевич', '+79004445566'),
(5, 'Васильев Игорь Викторович', '+79005556677'),
(6, 'Михайлова Elena Дмитриевна', '+79006667788'),
(7, 'Новиков Андрей Павлович', '+79007778899'),
(8, 'Федорова Ольга Игоревна', '+79008889900'),
(9, 'Морозов Сергей Александрович', '+79009990011'),
(10, 'Волков Дмитрий Олегович', '+79001234567'),
(11, 'Лебедева Марина Викторовна', '+79007654321');

INSERT INTO public.employee (employee_id, full_name, "position", phone) VALUES
(1, 'Смирнов Александр Юрьевич', 'Мастер-приемщик', '+79101112233'),
(2, 'Попов Виктор Николаевич', 'Старший механик', '+79102223344'),
(3, 'Соколов Денис Олегович', 'Механик', '+79103334455'),
(4, 'Лебедев Павел Аркадьевич', 'Автоэлектрик', '+79104445566'),
(5, 'Козлов Роман Геннадьевич', 'Механик', '+79105556677'),
(6, 'Новиков Илья Сергеевич', 'Мастер-приемщик', '+79106667788'),
(7, 'Морозов Антон Викторович', 'Диагност', '+79107778899'),
(8, 'Петров Максим Дмитриевич', 'Механик', '+79108889900'),
(9, 'Волков Олег Игоревич', 'Кузовщик', '+79109990011'),
(10, 'Соловьев Кирилл Андреевич', 'Механик', '+79101234567'),
(11, 'Васильев Юрий Петрович', 'Администратор', '+79107654321'),
(12, 'Зайцев Егор Михайлович', 'Механик', '+79101110000');

INSERT INTO public.service (service_id, name, price) VALUES
(1, 'Замена масла в двигателе', 1500.00),
(2, 'Замена тормозных колодок (передние)', 2500.00),
(3, 'Компьютерная диагностика', 1200.00),
(5, 'Замена фильтра салона', 1900.00),
(6, 'Ремонт подвески (замена рычага)', 4500.00),
(8, 'Замена ГРМ', 12000.00),
(9, 'Промывка инжектора', 3500.00),
(10, 'Регулировка развал-схождения', 2200.00),
(11, 'Заправка кондиционера', 2500.00),
(14, 'Технический осмотр', 800.00);

INSERT INTO public.car (car_id, model, vin, license_plate, year, client_id) VALUES
(1, 'Toyota Camry', 'VIN1234567890ABC1', 'А123АА77', 2018, 1),
(2, 'Lada Vesta', 'VIN2234567890ABC2', 'В234ВВ777', 2020, 2),
(3, 'Hyundai Solaris', 'VIN3234567890ABC3', 'С345СС199', 2015, 3),
(4, 'Kia Rio', 'VIN4234567890ABC4', 'К456КК77', 2019, 4),
(5, 'BMW X5', 'VIN5234567890ABC5', 'М567ММ799', 2021, 5),
(6, 'Volkswagen Polo', 'VIN6234567890ABC6', 'Н678НН50', 2017, 6),
(7, 'Mercedes-Benz E-Class', 'VIN7234567890ABC7', 'Е789ЕЕ77', 2022, 7),
(8, 'Skoda Octavia', 'VIN8234567890ABC8', 'О890ОО197', 2016, 8),
(9, 'Ford Focus', 'VIN9234567890ABC9', 'Р901РР78', 2014, 9),
(10, 'Nissan Qashqai', 'VIN0234567890ABC0', 'Т012ТТ99', 2018, 10),
(11, 'Mazda 6', 'VIN1134567890ABC1', 'У123УУ123', 2019, 11),
(13, 'Toyota Camry', 'Z7T12345678901234', 'А001АА77', 2020, 1);

INSERT INTO public.repair_order (order_id, order_date, status, car_id, employee_id) VALUES
(1, '2025-09-01', 'Завершен', 1, 1),
(2, '2025-09-04', 'Завершен', 2, 6),
(3, '2025-09-07', 'Завершен', 3, 1),
(4, '2025-09-08', 'Принят', 4, 6),
(5, '2025-09-12', 'Завершен', 5, 1),
(6, '2025-09-15', 'Завершен', 6, 6),
(7, '2025-09-18', 'В работе', 7, 11),
(8, '2025-09-20', 'Принят', 8, 1),
(9, '2025-09-22', 'Завершен', 9, 6),
(10, '2025-09-25', 'Завершен', 10, 1),
(11, '2025-09-28', 'В работе', 11, 6);

INSERT INTO public.order_details (detail_id, order_id, service_id, employee_id) VALUES
(1, 1, 1, 2),
(2, 1, 5, 2),
(3, 2, 2, 3),
(4, 3, 3, 7),
(6, 6, 6, 5),
(7, 9, 1, 10),
(8, 9, 10, 10),
(9, 10, 3, 7),
(10, 10, 11, 4),
(13, 4, 1, 2),
(14, 7, 8, 3),
(15, 11, 9, 5),
(17, 5, 14, 1),
(18, 8, 14, 1);

ALTER TABLE ONLY public.car ADD CONSTRAINT car_pkey PRIMARY KEY (car_id);
ALTER TABLE ONLY public.car ADD CONSTRAINT car_vin_key UNIQUE (vin);
ALTER TABLE ONLY public.client ADD CONSTRAINT client_pkey PRIMARY KEY (client_id);
ALTER TABLE ONLY public.employee ADD CONSTRAINT employee_pkey PRIMARY KEY (employee_id);
ALTER TABLE ONLY public.order_details ADD CONSTRAINT order_details_pkey PRIMARY KEY (detail_id);
ALTER TABLE ONLY public.repair_order ADD CONSTRAINT repair_order_pkey PRIMARY KEY (order_id);
ALTER TABLE ONLY public.service ADD CONSTRAINT service_pkey PRIMARY KEY (service_id);

ALTER TABLE ONLY public.car ADD CONSTRAINT car_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.client(client_id) ON DELETE CASCADE;
ALTER TABLE ONLY public.order_details ADD CONSTRAINT order_details_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employee(employee_id);
ALTER TABLE ONLY public.order_details ADD CONSTRAINT order_details_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.repair_order(order_id) ON DELETE CASCADE;
ALTER TABLE ONLY public.order_details ADD CONSTRAINT order_details_service_id_fkey FOREIGN KEY (service_id) REFERENCES public.service(service_id);
ALTER TABLE ONLY public.repair_order ADD CONSTRAINT repair_order_car_id_fkey FOREIGN KEY (car_id) REFERENCES public.car(car_id) ON DELETE CASCADE;
ALTER TABLE ONLY public.repair_order ADD CONSTRAINT repair_order_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employee(employee_id);

CREATE FUNCTION public.fn_check_car_year() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    IF NEW.year > EXTRACT(YEAR FROM CURRENT_DATE) THEN
        RAISE EXCEPTION 'Год выпуска автомобиля (%) не может быть больше текущего года', NEW.year;
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_before_insert_car BEFORE INSERT OR UPDATE ON public.car FOR EACH ROW EXECUTE FUNCTION public.fn_check_car_year();