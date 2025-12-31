-- SQL vs MYSQL vs Postgresql

-- SQL: universal lamguage, rdbms, stores, maintain data in db.
-- Mysql: RDBMS, opensource, small scalable apps, reduced performance, limited capabilities.
-- Postgresql: open source, rdbms, object oriented(inheritance), complex data types, supports complex queries
-- geographical data, full text search, advanced features, highly customizable, extensible.

in terminal:
after all credentials

\l                              --> list of databases;
Create database db_name;        --> database creation
\c db_name                      --> connect with DATABASE
\dt                             --> list of TABLES
\d tablename                    --> connect with TABLE;

-- DDL

-- Create Database;
postgres=# create database test;
CREATE DATABASE

-- Drop Database;
postgres=# drop database test;
DROP DATABASE

-- table Creation
CREATE TABLE table_name (
    column_name TYPE column_constraint,
)

postgres=# create table users(id int, name varchar(20), email varchar(20), date_of_birth date);
CREATE TABLE

-- alter
-- add
ALTER TABLE table_name
ADD COLUMN new_column_name data_type;

alter table users add pincode int;
-- rename
ALTER TABLE table_name
RENAME TO new_table_name;

alter table users rename pincode to pin;

-- drop
DROP TABLE table_name;

ALTER TABLE table_name drop column column_name;

ALTER TABLE users drop column pin;

-- truncate

TRUNCATE TABLE table_name;

TRUNCATE TABLE users;

-- DML

-- insert
INSERT INTO table_name (column1, column2, ...)
VALUES (value1, value2, ...);

insert into users(id, name, email, date_of_birth)
values(1, 'vishnu', 'vishnu@gmail.com', '2025-02-11');

-- update

UPDATE table_name
SET column1 = value1,
    column2 = value2, ...
WHERE condition;

update users
set name='Babu', email='babu@gmail.in' where id=1;

-- Delete
delete from table_name where condition;

delete from users where id=2;

-- select

select column_name from table_name;

select * from users;

select id, name from users;

select id, name from users where id=2;

-- Distinct

select distinct id, name from users where id=2;

-- clauses

-- WHERE
select column_name from table_name where (condition);

select id, name from users where id=2;

-- ORDER BY
SELECT column_name from table order by column_name desc/asc

select * from users order by id desc

-- LIMIT

SELECT column_name from table limit value;

select * from users order by id desc limit 2;

-- offset

SELECT column_name from table_name order by column_name desc/asc offset value;

select * from users order by id desc offset 2;

-- fetch

select column from users order by column desc fetch first number rows only;

select * from users order by id desc fetch first 2 rows only;

-- comparision operators

-- in

select * from users where name in  ('ram' , 'Vishnu');

-- between
select * from users where created_at between timestamp 
'2025-12-31 18:54:52.713007' and '2025-12-31 18:56:16.178195';

-- like

select * from TABLE where column like 'pattern';

select * from users where name like 'r%'

-- constraints:

-- NOT NULL

CREATE TABLE Persons (
    ID int NOT NULL,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255) NOT NULL,
    Age int
);


-- UNIQUE

CREATE TABLE person (
    id serial PRIMARY KEY,
    first_name VARCHAR (50),
    last_name VARCHAR (50),
    email VARCHAR (50) UNIQUE
);

-- PRIMARY KEY

CREATE TABLE Persons (
    ID int NOT NULL PRIMARY KEY,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255),
    Age int
);

-- DEFAULT

CREATE TABLE products(
   id SERIAL PRIMARY KEY,
   name VARCHAR(255) NOT NULL,
   price DECIMAL(19,2) NOT NULL DEFAULT 0
);

-- CHECK

CREATE TABLE employees (
    id serial PRIMARY KEY,
    first_name VARCHAR (50),
    last_name VARCHAR (50),
    birth_date DATE CHECK (birth_date > '1900-01-01'),
    joined_date DATE CHECK (joined_date > birth_date),
    salary numeric CHECK(salary > 0)
);

-- FOREIGN KEY

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL);


  CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT,
    CONSTRAINT fk_department FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
  );
  

INSERT INTO departments (department_name)
VALUES ('Human Resources'), ('Finance'), ('IT');

INSERT INTO employees (employee_name, department_id)
VALUES 
('Alice', 1),
('Bob', 2),
('Charlie', 3);
 

--  JOIN

CREATE TABLE zoo_1 (
    id INT PRIMARY KEY,
    animal VARCHAR(100) NOT NULL
;


CREATE TABLE zoo_2 (
    id INT PRIMARY KEY,
    animal VARCHAR(100) NOT NULL
);


INSERT INTO zoo_1 (id, animal)
VALUES
    (1, 'Lion'),
    (2, 'Tiger'),
    (3, 'Wolf'),
    (4, 'Fox');


INSERT INTO zoo_2 (id, animal)
VALUES
    (1, 'Tiger'),
    (2, 'Lion'),
    (3, 'Rhino'),
    (4, 'Panther');

-- INNER JOIN

    SELECT
    zoo_1.id id_a,
    zoo_1.animal animal_a,
    zoo_2.id id_b,
    zoo_2.animal animal_b
FROM
    zoo_1 
INNER JOIN zoo_2 ON zoo_1.animal = zoo_2.animal;

-- LEFT JOIN

SELECT
    zoo_1.id,
    zoo_1.animal,
    zoo_2.id,
    zoo_2.animal
FROM
    zoo_1
LEFT JOIN zoo_2 ON zoo_1.animal = zoo_2.animal;

-- RIGHT JOIN

SELECT
    zoo_1.id,
    zoo_1.animal,
    zoo_2.id,
    zoo_2.animal
FROM
    zoo_1
RIGHT JOIN zoo_2 ON zoo_1.animal = zoo_2.animal;

-- FULL OUTER JOIN

SELECT
    zoo_1.id,
    zoo_1.animal,
    zoo_2.id,
    zoo_2.animal
FROM
    zoo_1
FULL JOIN zoo_2 ON zoo_1.animal = zoo_2.animal;

-- INDEX
CREATE INDEX index_name
ON table_name (column_name);

-- TRIGGERS
CREATE TABLE COMPANY(
   ID INT PRIMARY KEY NOT NULL,
   NAME TEXT NOT NULL,
   AGE INT NOT NULL,
   ADDRESS CHAR(50),
   SALARY REAL
);


CREATE TABLE AUDIT(
   EMP_ID INT NOT NULL,
   ENTRY_DATE TEXT NOT NULL
);

CREATE OR REPLACE FUNCTION auditlog() RETURNS TRIGGER AS $$
BEGIN
   INSERT INTO AUDIT(EMP_ID, ENTRY_DATE) VALUES (NEW.ID, current_timestamp);
   RETURN NEW;
END;
$$ LANGUAGE plpgsql

INSERT INTO COMPANY (ID, NAME, AGE, ADDRESS, SALARY)
VALUES (1, 'Raju', 25, 'New-Delhi', 33000.00 );

SELECT * FROM COMPANY;