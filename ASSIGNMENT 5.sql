create database employee;
use employee;
create table Department(department_id int primary key,department_name varchar(30));
create table location(location_id int primary key,location varchar(30));
create table employees(employee_id int primary key,employee_name varchar(50),gender enum('m','f'),age int, hire_date date,designation varchar(50),department_id int,location_id int, salary decimal(10,2),
foreign key (department_id) references department(department_id),foreign key (location_id) references location(location_id));

alter table employees 
add column email varchar(100);
alter table employees
modify column designation varchar(250);
alter table employees
drop column age;
alter table employees
rename column hire_date to date_of_joining;

rename table department to departments_info;
rename table location to locations;

truncate table employees;

drop table employees;
drop database employee;

create database employee;
use employee;
create table departments(department_id int primary key,department_name varchar(100) NOT NULL UNIQUE);
create table location(location_id int primary key AUTO_INCREMENT,location varchar(30));
DROP table location;
create table location(location_id int primary key AUTO_INCREMENT,location varchar(30) NOT NULL UNIQUE);
create table employees(employee_id int primary key,employee_name varchar(50) NOT NULL,gender char(1) CHECK(gender in('M','F')),age int CHECK(age>= 18), 
hire_date date DEFAULT(current_date),designation varchar(250),department_id int,location_id int, salary decimal(10,2),
foreign key (department_id) references departments(department_id),foreign key (location_id) references location(location_id));