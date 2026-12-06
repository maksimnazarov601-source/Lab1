-- ============================================================
-- Лабораторная работа №1 «Создание таблиц». Вариант 18
-- СУБД: PostgreSQL. База данных: lab8
-- Таблицы: Лаборатории (главная), Расписание (зависимая)
-- ============================================================

-- База данных создаётся отдельно (в pgAdmin или командой):
-- CREATE DATABASE lab8;

DROP TABLE IF EXISTS raspisanie;
DROP TABLE IF EXISTS laboratorii;

-- Главная таблица: Лаборатории
-- Первичный ключ с автоинкрементом (SERIAL)
CREATE TABLE laboratorii (
    nomer_laboratorii          SERIAL        PRIMARY KEY,
    nazvanie                   VARCHAR(100)  NOT NULL,
    rod_deyatelnosti           VARCHAR(100)  NOT NULL,
    zaveduyushchiy             VARCHAR(100),                       -- может быть пустым (вакансия)
    kolichestvo_rabochih_mest  INTEGER       NOT NULL CHECK (kolichestvo_rabochih_mest > 0),
    proektnoe_oborudovanie     BOOLEAN       NOT NULL DEFAULT FALSE,
    nomer_kafedry              INTEGER       NOT NULL
);

-- Зависимая таблица: Расписание
-- Внешний ключ nomer_laboratorii -> laboratorii, с каскадным обновлением и удалением
CREATE TABLE raspisanie (
    nomer_gruppy       VARCHAR(10)   NOT NULL,
    nomer_laboratorii  INTEGER       NOT NULL,
    disciplina         VARCHAR(100)  NOT NULL,
    den_nedeli         VARCHAR(15)   NOT NULL
        CHECK (den_nedeli IN ('Понедельник','Вторник','Среда','Четверг','Пятница','Суббота')),
    nomer_pary         INTEGER       NOT NULL CHECK (nomer_pary BETWEEN 1 AND 8),
    PRIMARY KEY (nomer_gruppy, den_nedeli, nomer_pary),
    FOREIGN KEY (nomer_laboratorii) REFERENCES laboratorii (nomer_laboratorii)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
