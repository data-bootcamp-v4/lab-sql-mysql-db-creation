CREATE DATABASE IF NOT EXISTS lab_mysql;

USE lab_mysql;

drop table if exists invoices;
drop table if exists cars;
drop table if exists salespersons;
drop table if exists customers;


create table cars(
 car_id INT PRIMARY KEY,
 vin CHAR(17),
 manufacturer VARCHAR(25),
 model VARCHAR(20),
 year CHAR(4),
 colour VARCHAR(25)
 );
 


create table salespersons(
s_id INT UNIQUE,
salesperson_id INT PRIMARY KEY,
name VARCHAR(20),
store VARCHAR(20)
);



create table customers(
c_id INT UNIQUE,
customer_id INT PRIMARY KEY,
name VARCHAR(40),
phone_number VARCHAR(20),
email VARCHAR(50),
address VARCHAR(50),
city VARCHAR(25),
state VARCHAR(30),
country CHAR(20),
zipcode VARCHAR(10)
);



create table invoices(
i_id INT UNIQUE,
invoice_id VARCHAR(20) PRIMARY KEY,
date DATE,
car_id INT,
customer_id INT,
salespersons_id INT,

constraint fk_car_id
FOREIGN KEY (car_id)
REFERENCES cars(car_id),

constraint fk_salespersons_id
FOREIGN KEY (salespersons_id)
REFERENCES salespersons(salesperson_id),

constraint fk_customer_id
FOREIGN KEY (customer_id)
REFERENCES customers(c_id)

);

select * from cars;
select * from customers;
select * from salespersons;
select * from invoices;