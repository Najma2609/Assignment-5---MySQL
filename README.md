
# Assignment-5---MySQL
DDL commands and constraints
created database employee;
used DDL COMMANDS : CREATE ,ALTER, MODIFY, RENAME ,DROP AND TRUNCATE

CREATE	:Builds a new database or object (table, view, index) SYTAX:	CREATE TABLE table_name (col1 datatype, col2 datatype);

created table Department(department_id int primary key,department_name varchar(30));
created table location(location_id int primary key,location varchar(30));
created table employees(employee_id int primary key,employee_name varchar(50),gender enum('m','f'),age int, hire_date date,designation varchar(50),department_id int,location_id int, salary decimal(10,2),
foreign key (department_id) references department(department_id),foreign key (location_id) references location(location_id));
where Primary Key (PK) Uniquely identifies each record 
used data types  int - integer ,VARCHAR(n)). Only uses as much storage as the actual text requires- up to n characters, ENUM (enumeration) is a string data type that restricts a column's value to a predefined list of allowed options,DECIMAL(p, s)  (where p is total digits and s is digits after the decimal).
 
ALTER:	Modifies an existing object (e.g., adding, deleting, or changing columns).	SYNTAX:ALTER TABLE table_name ADD col_name datatype;
DROP:	Permanently deletes an entire object along with its data and structure.	SYNTAX:DROP TABLE table_name;
TRUNCATE:	Deletes all rows from a table quickly while keeping the table structure intact.	SYNTAX:TRUNCATE TABLE table_name;
RENAME	:Changes the name of an existing database object.SYTAX:	RENAME TABLE old_name TO new_name;

alter table employees 
add column email varchar(100);
alter table employees
modify column designation varchar(250);
alter table employees
drop column age;
alter table employees
rename column hire_date to date_of_joining;
truncate table employees;

drop table employees;
drop database employee;

RECREATED DATABASE AND ADDED CONSTARINTS

NOT NULL:Ensures a column cannot have a NULL (empty) value.	Requiring every user to have a username.
UNIQUE:	Ensures all values in a column are different.	Preventing duplicate email addresses.
PRIMARY KEY	Uniquely identifies each row; combines NOT NULL and UNIQUE.	Assigning a unique employee_id to each record.
FOREIGN KEY	Links two tables together by referencing a PRIMARY KEY in another table.	Linking department_id to a valid employee_id.
CHECK	Ensures that all values in a column satisfy a specific condition.	Ensuring age >= 18 .
DEFAULT	Sets a default value for a column when no value is specified.hire_date when specified default current date	

create table departments(department_id int primary key,department_name varchar(100) NOT NULL UNIQUE);
create table location(location_id int primary key AUTO_INCREMENT,location varchar(30));
DROP table location;
create table location(location_id int primary key AUTO_INCREMENT,location varchar(30) NOT NULL UNIQUE);
create table employees(employee_id int primary key,employee_name varchar(50) NOT NULL,gender char(1) CHECK(gender in('M','F')),age int CHECK(age>= 18), 
hire_date date DEFAULT(current_date),designation varchar(250),department_id int,location_id int, salary decimal(10,2),
foreign key (department_id) references departments(department_id),foreign key (location_id) references location(location_id));.

