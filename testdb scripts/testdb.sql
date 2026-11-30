CREATE DATABASE testdb;
CREATE USER dev WITH ENCRYPTED PASSWORD '7922448';
GRANT ALL PRIVILEGES ON DATABASE testdb TO dev;
ALTER DATABASE testdb OWNER TO dev;
REVOKE CONNECT ON DATABASE testdb FROM PUBLIC;


CREATE TABLE t1
(
    id serial NOT NULL,
    num integer,
    CONSTRAINT t1_pkey PRIMARY KEY (id)
);

CREATE TABLE t2
(
    id integer,
    num integer,
);

CREATE TABLE t8 (
    t8_id integer PRIMARY KEY,
    t8_f1 varchar(2),
    t8_f2 varchar(2),
    t8_f3 varchar(2)
);

INSERT INTO t8 (t8_id, t8_f1, t8_f2, t8_f3)
VALUES(1, 'A1', 'B3', 'C2'),
(1, 'A1', 'B3', 'C2'),

