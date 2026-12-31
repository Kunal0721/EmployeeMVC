create database employee_db;

use employee_db;

create table employee(
	id int primary key auto_increment, 
	name varchar(100) not null, 
	salary decimal(10, 2), 
	email varchar(100) not null unique key, 
	department varchar(100), 
	check (salary >= 0 and salary >= 15000)
);