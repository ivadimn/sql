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
MERGE INTO t1 t1_trg
USING (SELECT ROWID R_ID FROM t1 WHERE c1 IS NOT NULL) t1_src
ON (t1_trg.ROWID = t1_src.R_ID)
WHEN MATCHED THEN UPDATE SET t1_trg.c1 = NULL;
(здесь ошибка, разобраться с MERGE)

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

-- Вопрос 5
-- В таблице T1 одно поле C1 NUMBER, три записи C1 = 1, C1 = 2, C1 = 3.
-- В таблице T2 одно поле C2 NUMBER, одна запись с C2 = 1.
-- Сколько строк выведет запрос SELECT C1 FROM T1 UNION ALL SELECT C2 FROM T2

DELETE FROM t1;
INSERT INTO t1(c1) VALUES(1), (2), (3);
SELECT c1 FROM t1 UNION ALL SELECT c2 FROM t2;
-- ответ 4 записи

-- Вопрос 6
-- В базе данных предложено сделать протоколирование факта удаления
-- произвольного количества строк из таблицы в независимости от того,
-- подтвердится оно или нет. Какую технику следует применить?
--
-- Ответ: Таблица протокола, триггер AFTER DELETE + автономная транзакция

-- Вопрос 7
-- При помощи какой техники можно пронумеровать записи
-- в таблице T1 с полями C1 VARCHAR(20), SORT_ID NUMBER,
-- в поле SORT_ID не гарантируется уникальность
--
CREATE TABLE t17 (
	c1 varchar(20),
	sort_id integer
);

--ответ
SELECT row_number() over (ORDER BY sort_id), c1, sort_id FROM t17;

-- Вопрос 8
-- Нужно вывести дату, соответствующую концу текущего месяца.
-- Выберите все подходящие варианты
--
SELECT date_trunc('month', TIMESTAMP '2026-12-02') + INTERVAL '1 month - 1 day';

-- Вопрос 9
-- В таблице T1 одно поле C1 NUMBER.
-- Нужно вывести значение поля C1, если оно положительно, и 0,
-- если оно отрицательно. Выберите подходящие варианты

-- Вопрос 10
-- В таблице T1 первичный ключ T1_ID NUMBER, атрибут T1_F1 VARCHAR2(20).
-- В таблице T2 первичный ключ T2_ID NUMBER, внешний ключ T2_T1_ID на таблицу T1 (T1_ID),
-- атрибут T2_F2 VARCHAR2(20)
--
CREATE TABLE t100(
	t1_id integer PRIMARY KEY,
	t1_f1 varchar(20)
);
INSERT INTO t100 (t1_id, t1_f1) VALUES(1, 'A1'), (2, NULL), (3, 's1');
--
CREATE TABLE t200(
	t2_id integer PRIMARY KEY,
	t2_t1_id integer,
	t2_f2 varchar(20),
	CONSTRAINT fk_t100_id FOREIGN KEY (t2_t1_id) REFERENCES t100(t1_id)
);

CREATE VIEW V1 (T1_ID, T2_CNT) AS
SELECT T1_ID, COUNT(T2_ID)
FROM T100 LEFT JOIN T200 ON T1_ID = T2_T1_ID
GROUP BY T1_ID
ORDER BY 2 DESC;

-- ответ
-- Будет создано представление с идентификатором из таблицы T1
-- и количеством подчиненных записей из таблицы T2,
-- включая нули, отсортированные по убыванию

-- Вопрос 11
-- В таблице T1 два поля C1 NUMBER и C2 NUMBER,
-- три записи, среди которых есть нули и NULL.
-- Создается представление для просмотра результата их деления
-- CREATE VIEW V1 AS SELECT C1, C2, C1 / C2 AS C3 FROM T1.

CREATE TABLE t111(
	c1 integer,
	c2 integer
);

CREATE VIEW v1 AS SELECT c1, c2, c1 / c2 AS c3 FROM t111;

-- ответ
-- Представление будет создано успешно,
-- но при запросе к нему выведет ошибку «делитель равен нулю»

-- Вопрос 12
-- В таблице T1 одно поле C1 NUMBER, индексы отсутствуют.
-- Нужно подсчитать кол-во положительных и отрицательных
-- значений в этом поле. Какой вариант позволит сделать это за один проход таблицы?


-- Продвинутый уровень
--
-- Вопрос 1
-- Какая команда очищает поле C1 в таблице T1
-- ответ
UPDATE T1 SET C1 = NULL;


-- Вопрос 2
-- В таблице T1 одно поле C1 NUMBER,
-- четыре записи C1 = 1, C1 = 2, С1 = 3 и C1 = NULL.
-- Сколько записей вернет запрос SELECT * FROM T1 WHERE C1 <> 2
--
-- ответ 2 заприси

-- Вопрос 3
-- Процедура P1 производит DML операцию №1 и подтверждает транзакцию.
-- Процедура P2 вызывает процедуру P1, DML-операцию №2 после чего генерирует исключение.
-- Что произойдет в результате запуска процедуры P2?
-- ответ
-- Данные операции №1 сохранятся,
-- данные операции №2 не сохранятся, возникнет необработанная ошибка

-- Вопрос 4
-- Какой синтаксис позволяет сгруппировать данные с подытогами
-- ответ
GROUP BY GROUPING SETS
GROUP BY ROLLUP
GROUP BY CUBE

-- Вопрос 5
-- В таблице T1 одно поле C1 NUMBER, три записи C1 = 1, C1 = 2, C1 = 3.
-- В таблице T2 одно поле C2 NUMBER, одна запись с C2 = 1.
-- Сколько строк выведет запрос SELECT C1 FROM T1 MINUS SELECT C2 FROM T2

SELECT c1 FROM t1 EXCEPT SELECT c2 FROM t2;

-- ответ 2 строки

-- Вопрос 6
-- В таблице T1 два поля C1 NUMBER и C2 CHAR(1),
-- три записи, среди которых есть нули и NULL.
-- Создается представление для просмотра результата их деления
-- CREATE VIEW v1 AS SELECT c1, c2, c1 / c2 AS c3 FROM t1 ORDER BY c1
--
CREATE TABLE t21(
	c1 integer,
	c2 char(1)
);

-- ответ
-- При создании представления произойдет ошибка несоответствия типов данных
-- или ??Представление будет создано успешно, но при запросе к нему выведет
-- ошибку несоответствия типов данных

-- Вопрос 7
-- В таблице T1 представлены суммы поступлений на счет.
CREATE TABLE t32 (
	income_date date,
	amount integer
);

SELECT MIN(income_date) FROM
(SELECT INCOME_DATE,
	amount,
	SUM(AMOUNT) OVER(ORDER BY INCOME_DATE) AS CUMUL_SUM FROM T32)
	WHERE CUMUL_SUM >= 3500;


-- ответ
-- Будет вычислена самая ранняя дата, когда владелец
-- счета сможет погасить задолженность в размере 3.500
-- подробно изучить оператор OVER


-- Вопрос 8 
WITH t
    AS (SELECT LEVEL n
    FROM DUAL
    CONNECT BY LEVEL <= :s)
SELECT t1.n ||' по 1 рублю, ' ||
       t2.n ||' по 2 рубля, ' ||
       t3.n ||' по 5 рублей'
FROM 1 * t1.n + 2 * t2.n + 5 * t3.n = :S
ORDER BY t1.n DESC, t2.n DESC, t3.n DESC;

-- Что позволяе узнать данный запрос?

-- Ответ
-- Все варианты как разбить сумму в S рублей 
-- монетками по 1, 2 и 5 рублей
-- подробно изучить оператор WITH

-- Вопрос 9
WITH t
    AS (SELECT LEVEL n, LEVEL * LEVEL n2
    FROM DUAL
    CONNECT BY LEVEL <= :S)
SELECT t1.n
FROM t t1
WHERE NOT EXISTS 
    (SELECT 1
        FROM t t2
        WHERE t1.n >= t2.n2
        AND t2.n != 1
        AND MOD(t1.n, t2.n) = 0);


-- ответ
-- Вывести все простые числа, меньшие чем S
-- изутить WITH
 
-- Вопрос 10
CREATE TABLE t31 (
	val char(1),
	cnt integer
);
INSERT INTO t31(val, cnt) VALUES('A', 1), ('B', 3);

SELECT q.val, q.cnt
FROM (SELECT DISTINCT row_number() rn,
					t.val,
					t.cnt,
					LEVEL 1
				FROM t31 t
				CONNECT BY LEVEL <= t.cnt) q
ORDER BY q.rn;
-- в Postgresql это не работает

--ответ
--Продублировать значение VAL в количестве CNT штук подряд

-- Вопрос 11
-- В таблице T1 одно поле C1 CHAR(1), четыре записи C1 = ‘A’ 
-- (два раза) и C1=’B’ (два раза). 
-- Какое значение выведет запрос 
-- SELECT LISTAGG(DISTINCT C1) WITHIN GROUP (ORDER BY C1 DESC) FROM T1
-- 
CREATE TABLE t33 (
	c1 CHAR(1)
);
INSERT INTO t33(c1) VALUES('A'), ('B'), ('B'), ('A'); 

-- ответ BA
-- В Postgresql это не работает


-- Вопрос 12
-- таблице T1 одно поле C1 CHAR(1), C2 NUMBER, 
-- две записи C1 = ‘A’ и C1=’B’. 
-- Вывести сумму по полю C2 для значений из C1 = ‘B’

CREATE TABLE t34 (
	c1 char(1),
	c2 integer
);

INSERT INTO t34(c1, c2) VALUES('A', 2), ('B', 3);

-- Ответ
--  Все варианты (MAX и MIN работают с типом CHAR)

-- Вопрос 13
-- Дать права на отбор и обновление данных
-- таблицы T1 пользователю USER1
-- Ответ 
GRANT SELECT, UPDATE ON T1 TO USER1

-- Вопрос 14
-- У роли ROLE1 не указано прав на таблицу T1. 
-- У пользователя USER1, входящего в роль ROLE1, 
-- есть все индивидуальные права на таблицу T1. 
-- Как запретить этому пользователю удалять данные из таблицы T1
-- Ответ
REVOKE DELETE ON T1 FROM USER1
REVOKE DELETE ON T1 FROM ROLE1, USER1

-- Вопрос 15
-- В запросе Q1 используется вычисление сложного подзапроса Q2, 
-- возвращающего число, и анализируется значение этого подзапроса, 
-- которое сравнивается с нулем, и берется большее, 
-- так что Q2 используется фактически дважды. 
-- Как упростить запрос и одновременно ускорить его?
SELECT CASE WHEN (SELECT ...) /* Q2 */ < 0 THEN 0 
ELSE (SELECT ...) /* Q2 */ FROM...

--Ответы
SELECT GREATEST((SELECT …), 0) FROM …
Переписать весь запрос в виде CTE, если возможно
WITH Q2 AS (SELECT …)
SELECT CASE WHEN Q2… FROM …