create database if not exists
lab_mysql;

use lab_mysql;

create table cars (id int auto_increment primary key,
vin varchar(100),
manufacturer varchar(100),
model varchar(100),
year int,
color varchar(100));

 
create table customers (id int  auto_increment primary key,
customer_id varchar(100),
name varchar(100),
phone_number varchar (100),
email varchar (100),
address varchar(100),
city varchar(100),
state_province varchar(100),
country varchar (100),
zip_postalcode varchar(100));

create table salespersons (id int auto_increment primary key,
staff_id varchar(100),
name varchar(100),
store varchar(100));

create table invoices (id int auto_increment primary key,
invoice_number varchar (100),
 date date,
 car_id int,
customer_id int,
salesperson_id int,
foreign key (car_id) references cars(id),
foreign key (customer_id) references customers(id),
foreign key (salesperson_id) references salespersons(id));


SHOW TABLES FROM lab_mysql;

