CREATE DATABASE testdb;
CREATE USER dev WITH ENCRYPTED PASSWORD '7922448';
GRANT ALL PRIVILEGES ON DATABASE testdb TO dev;
ALTER DATABASE testdb OWNER TO dev;
REVOKE CONNECT ON DATABASE testdb FROM PUBLIC;

--Базовый уровень
--Вопрос 3:
--В таблице T1 одно поле C1 NUMBER,
--три записи со значением C1 = 1, С1 = 2 и С1 = NULL.
--Сколько записей вернет запрос SELECT * FROM T1 WHERE C1 <> NULL

CREATE TABLE t1 ( c1 integer );
INSERT INTO t1(c1) VALUES(1), (2), (NULL);
SELECT * FROM t1 WHERE c1 <> NULL;
-- 0 строк


-- Вопрос 4
-- В таблице T1 одно поле C1 NUMBER,
-- три записи C1 = 1, C1 = 1 и С1 = NULL.
-- Какое значение выведет запрос SELECT SUM(C1) FROM T1
-- таблица t1
SELECT SUM(c1) FROM t1;
-- ответ 2

-- Вопоос 5
-- В таблице T1 одно поле C1.
-- Что сделает запрос
-- SELECT C1 FROM T1 GROUP BY C1 HAVING COUNT(*) > 1
INSERT INTO t1(c1) VALUES(1);
SELECT c1 FROM t1 GROUP BY c1 HAVING COUNT(*) > 1;
-- все дублирующиеся записи
--

-- Вопрос 6
-- В таблице T1 одно поле C1 NUMBER, три записи C1 = 1, C1 = 2, C1 = NULL.
-- Какое значение первым выведет запрос
-- SELECT С1 FROM T1 ORDER BY C1 DESC NULLS LAST
SELECT c1 FROM t1 ORDER BY c1 DESC NULLS LAST;
-- ответ 2

-- Вопрос 7
-- В таблице T1 одно поле C1 NUMBER, три записи C1 = 1, C1 = 2, C1 = NULL.
-- В таблице T2 одно поле C2 NUMBER, одна запись с C2 = 1.
-- Сколько строк выведет запрос SELECT C1 FROM T1 UNION SELECT C2 FROM T2
--
CREATE TABLE t2 (c2 integer);
INSERT INTO t2(c2) VALUES(1);
SELECT c1 FROM t1 UNION SELECT c2 FROM t2;
-- UNION объединяет, но отсекает дубликаты
-- в нашем случае ответ 4

-- Вопрос 8
-- В таблице T1 первичный ключ T1_ID NUMBER,
-- несколько полей атрибутов T1_F1, T1_F2… T1_Fn.
-- В таблице T2 первичный ключ T2_ID, внешний ключ T2_T1_ID на таблицу T1 (T1_ID).

CREATE TABLE t8 (
    t8_id integer PRIMARY KEY,
    t8_f1 varchar(2),
    t8_f2 varchar(2),
    t8_f3 varchar(2)
);
INSERT INTO t8 (t8_id, t8_f1, t8_f2, t8_f3)
VALUES(1, 'A1', 'B3', 'C2'),
(2, NULL, 'B5', 'N0'),
(3, S1, NULL, 'N1');

CREATE TABLE t9 (
    t9_id integer PRIMARY KEY,
    t9_t8_id integer,
    t9_f1 varchar(2),
    t9_f2 varchar(2),
    CONSTRAINT fk_t8_id FOREIGN KEY (t9_t8_id) REFERENCES t8 (t8_id)
);
INSERT INTO t9 (t9_id, t9_t8_id, t9_f1, t9_f2)
VALUES (10, 1, 'V1', 'M2'),
(11, 1, 'V2', NULL),
(12, 2, NULL, M1);

-- Сколько строк выведет запрос
-- SELECT T2_ID, T1_ID, T1_F1 FROM T2 LEFT JOIN T1 ON T2_T1_ID = T1_ID
SELECT t9_id, t8_id, t8_f1 FROM t9 LEFT JOIN t8 ON t9_t8_id = t8_id;
-- ответ 3 строки

-- Вопрос 9
-- В таблице T1 одно поле C1 CHAR(1), 
-- две записи C1 = ‘A’ и C1 = ‘B’. 
-- Какое значение выведет запрос SELECT SUM(C1) FROM T1

CREATE TABLE t10 (c1 CHAR(1));
INSERT INTO t10(c1) VALUES('A'), ('B');
SELECT SUM(c1) FROM t10;

-- будет ошибка

-- Вопрос 10
-- Какое значение выведет функция EXTRACT(YEAR FROM CURRENT_DATE)
-- ответ - ГОД

-- СРЕДНИЙ УРОВЕНЬ

-- Вопрос 1
-- В таблице T1 есть одно поле C1. Как удалить все пустые строки из этой таблицы?
-- ответ DELETE FROM t1 WHERE c1 IS NULL;  
MERGE INTO T1 T1_TRG
USING (SELECT ROWID R_ID, C1 FROM T1) T1_SRC
ON (T1_TRG.ROWID = T1_SRC.R_ID)
WHEN MATCHED THEN
UPDATE SET T1_TRG.C1 = T1_SRC.C1 WHERE T1_SRC.C1 IS NULL
DELETE WHERE T1_TRG.C1 IS NULL; (здесь ошибка, разобраться с MERGE)

-- Вопрос 2
-- С помощью какой команды можно очистить все записи таблицы?
DELETE FROM ...
TRUNCATE TABLE

-- Вопрос 3
-- В таблице T1 одно поле C1 NUMBER, 
--три записи C1 = 1, С1 = 1 и C1 = NULL. 
--Сколько записей вернет запрос SELECT * FROM T1 WHERE COALESCE(C1, 1) = 1
SELECT * FROM t1 WHERE COALESCE(c1, 1) = 1

-- ответ 3 строки
-- Для оптимизации запросов вместо WHERE COALESCE(col, 0) = 0 
-- лучше использовать явную проверку: WHERE col IS NULL OR col = 0, 
-- что позволяет планировщику эффективнее использовать индексы. ⁠

-- Вопрос 4
-- В таблице T1 одно поле C1 CHAR(1), 
-- три записи C1 = ‘A’, C1 = ‘B’, C1 = NULL. 
-- Какое значение выведет запрос SELECT MIN(C1) FROM T1
-- выведет 'A'



