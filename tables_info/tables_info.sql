-- Tables list :

-- Company.Employees for DDL operations (create, alter, rename, truncate, drop)
-- Company.Managers for DML operations (insert, update, delete)
-- Company.Drivers for DQL operations (select, distinct, where, order by, limit, offset)

-- School.Students for aggregate functions (min, max, sum, avg, count)
-- School.students_data for joins (inner, left, right, cross, and self joins)
-- School.department_data for joins (inner, left, right, cross, and self joins)

-- Company.developers_data for combining data operations (union, union all)
-- Company.testers_data for combining data operations (union, union all)

-- Persons.persons_data for constraints and keys (not null, unique, primary key, check, default, auto_increment)

-- College.Students for window functions (row_number(), rank(), dense_rank())
-- College.Students for Comments (single-line comment, multi-line comment)
-- College.Teachers for null values (is null, is not null)

-- Company.Drivers for operators (arithmetic operators, comparison operators, logical operators)
-- Company.developers_data for combining data operations (logical operators)

-- Products.books_data for logical operators (any, all, exists)
-- Products.clothes_data for logical operators (any, all, exists)
-- products.pens_data for logical operators (any, all, exists)

-- Persons.persons_data_1 for database objects (indexes, views)
-- School.Students for database objects (stored procedures)

-- Persons.persons_data_2 for date time functions (date, datetime, timestamp, time, year)

-- School.Students for case statement

-- School.workers_data for null functions (coalesce, ifnull)

-- Company.Drivers for transactions datacontrol (commit, rollback)
-- ------------------------------------------------------------------------------------------------------------
-- 1) Employees table :

create database Company;

use Company;

create table Employees (
id int,
name varchar(255),
salary int);

insert into Employees (id, name, salary)
values
(101, 'Anusha', 90500),
(201, 'Bindhu', 85600),
(301, 'Chitra', 45000),
(401, 'Divya', 20500);

select * from Employees;
-- ============================================================================================================
-- 2) Managers table :

use Company;

create table Managers (
id int,
name varchar(255),
department varchar(255));

insert into Managers (id, name, department)
values
(101, 'Anusha', 'Sales'),
(201, 'Bindhu', 'Marketing'),
(301, 'Chitra', 'Finance'),
(401, 'Divya', 'IT');

select * from Managers;
-- ============================================================================================================
-- 3) Drivers table : 

use Company;

create table Drivers (
id int,
name varchar(255),
shift varchar(255),
salary int);

insert into Drivers (id, name, shift, salary)
values
(101, 'Anusha', 'Day', 60500),
(201, 'Bindhu', 'Day', 55000),
(101, 'Anusha', 'Day', 60500),
(301, 'Chitra', 'Day', 50000),
(401, 'Divya', 'Night', 45000),
(501, 'Eesha', 'Night', 45000),
(601, 'Fathima', 'Night', 35000);

select * from Drivers;
-- ============================================================================================================
-- 4) Students table : 

create database School;

use School;

create table Students (
id int,
name varchar(255),
branch varchar(255),
marks int);

insert into students (id, name, branch, marks)
values
(101, 'Anusha', 'ECE', 99),
(102, 'Bindhu', 'ECE', 32),
(103, 'Chitra', 'ECE', 75),
(104, 'Divya', 'ECE', 25),
(201, 'Eesha', 'Mech', 17),
(202, 'Fathima', 'Mech', 84),
(203, 'Ganga', 'Mech', 35),
(204, 'Harika', 'Mech', 10);

select * from students;
-- ============================================================================================================
-- 5) students_data table :

use School;

create table students_data (
student_id int,
student_name varchar(255),
student_marks int);

insert into students_data
values
(101, 'Anusha', 90),
(201, 'Bindhu', 80),
(301, 'Chitra', 50);

select * from students_data;
-- ============================================================================================================
-- 6) department_data table :

use School;

create table department_data (
dept_id int,
dept_name varchar(255));

insert into department_data 
values
(101, 'Sales'),
(201, 'Banking'),
(101, 'Marketing'),
(401, 'Finance');

select * from department_data;
-- ============================================================================================================
-- 7) developers_data table :

use Company;

create table developers_data (
dev_id int,
dev_name varchar(255),
dev_salary int);

insert into developers_data 
values
(101, 'Anusha', 55000),
(201, 'Bindhu', 45000),
(201, 'Bindhu', 45000),
(301, 'Chitra', 30000);

select * from developers_data;
-- ============================================================================================================
-- 8) testers_data table :

use Company;

create table testers_data (
test_id int,
test_name varchar(255),
test_salary int);

insert into testers_data 
values
(301, 'Chitra', 30000),
(401, 'Divya', 25000),
(501, 'Eesha', 25000);

select * from testers_data;
-- ============================================================================================================
-- 9) persons_data table :

create database Persons;

use Persons;

create table persons_data (
id int,
name varchar(255),
age int,
area varchar(255));

insert into persons_data (id, name, age, area)
values
(1, 'Anusha', 20, 'Ahmedabad'),
(2, 'Bindhu', 21, 'Bangalore');

select * from persons_data;
-- ============================================================================================================
-- 10) Students table :

create database College;

use College;

create table Students (
id int,
name varchar(255),
branch varchar(255),
marks int);

insert into Students
values
(101, 'Anusha', 'ECE', 99),
(102, 'Bindhu', 'ECE', 85),
(103, 'Chitra', 'ECE', 85),
(104, 'Divya', 'ECE', 76),
(101, 'Anusha', 'ECE', 99),
(201, 'Eesha', 'Mech', 92),
(202, 'Fathima', 'Mech', 92),
(203, 'Ganga', 'Mech', 92),
(204, 'Harika', 'Mech', 74),
(205, 'Indhu', 'Mech', 36),
(202, 'Fathima', 'Mech', 92);

select * from Students;
-- ============================================================================================================
-- 11) Teachers table : 

use College;

create table Teachers (
name varchar(255),
salary int);

insert into Teachers (name, salary)
values
('Anusha', 55000),
('Bindhu', null),
(null, 35000),
(null, null);

select * from Teachers;
-- ============================================================================================================
-- 12) books_data table :

create database Products;

use Products;

create table books_data (
book_id int,
book_name varchar(255),
book_cost int,
book_area varchar(255));

insert into books_data 
values
(1, 'C', 100, 'Hyderabad'),
(2, 'Java', 200, 'Bangalore'),
(3, 'Python', 300, 'Mumbai'),
(4, 'R', 400, 'Chennai'),
(5, 'Scala', 500, 'Delhi');

select * from books_data;
-- ============================================================================================================
-- 13) clothes_data table :

use Products;

create table clothes_data (
clothes_id int,
clothes_name varchar(255),
clothes_area varchar(255));

insert into clothes_data 
values
(6, 'Shirt', 'Mumbai'),
(7, 'Pant', 'Kolkata'),
(8, 'Baniyan', 'Hyderabad'),
(9, 'Hoodie', 'Pune');

select * from clothes_data;
-- ============================================================================================================
-- 14) pens_data table :

use Products;

create table pens_data (
pen_id int,
pen_name varchar(255),
pen_area varchar(255));

insert into pens_data 
values
(6, 'White Pen', 'Delhi'),
(7, 'Black Pen', 'Chennai'),
(8, 'Blue Pen', 'Mumbai'),
(9, 'Red Pen', 'Bangalore'),
(10, 'Green Pen', 'Hyderabad');

select * from pens_data;
-- ============================================================================================================
-- 15) persons_data_1 table :

use Persons;

create table persons_data_1 (
id int,
name varchar(255),
age int,
area varchar(255));

insert into persons_data_1 (id, name, age, area)
values
(1, 'Anusha', 21, 'Ahmedabad'),
(2, 'Bindhu', 22, 'Bangalore'),
(3, 'Chitra', 23, 'Chennai'),
(1, 'Anusha', 21, 'Ahmedabad');

select * from persons_data_1;
-- ============================================================================================================
-- 16) persons_data_2 table :

use Persons;

create table persons_data_2 (
id int,
name varchar(255),
dob date);

insert into persons_data_2
values
(1, 'Anusha', '2001-01-21'),
(2, 'Bindhu', '2002-02-22'),
(3, 'Chitra', '2003-03-23');

select * from persons_data_2;
-- ============================================================================================================
-- 17) workers_data table : 

use School;

create table workers_data (
worker_id int,
worker_name varchar(255),
worker_salary int,
worker_expenses int);

insert into workers_data
values
(1, 'Anusha', 55000, 15000),
(2, 'Bindhu', 40000, null),
(3, 'Chitra', 30000, 10000);

select * from workers_data;
-- ============================================================================================================