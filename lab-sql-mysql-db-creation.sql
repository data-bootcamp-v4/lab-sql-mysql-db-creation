create database if not exists lab_mysql;
use lab_mysql; 

create table cars (
     id int auto_increment primary key,
     vin varchar(20) unique,
     manufacturer varchar (50),
     year int,
     colour varchar (30)
     ); 
     
    show databases;  
    
    select * from cars; 
    
create table customers (
id int auto_increment primary key,
name varchar(30), 
phoneNumber int unique, 
email varchar (25) unique, 
address varchar(20),
city varchar(20),
province varchar(20),
country varchar(20),
zipcode varchar(10)
); 

SHOW TABLES;

create table salesperson(
id int auto_increment primary key, 
name varchar (50), 
store varchar(20)
); 


select * from salesperson ; 
    
create table invoices (
id int auto_increment primary key,
date DATE,
carID int,
customerID int,
salespersonID int, 
foreign key(carID) references cars(id), 
foreign key(customerID) references customers(id), 
foreign key(salespersonID) references salesperson(id) 
); 

describe cars; 

insert into cars
(id, vin, manufacturer, year, colour)
values
(1, '3K096I98581DHSNUP', 'Volkswagen', 2019, 'Blue'),
(2, 'ZM8G7BEUQZ97IH46V', 'Peugeot', 2019, 'Red');

insert into customers 
(name, phoneNumber, email, address, city,province,country, zipcode )
values 
('Anna Schmidt', 491512345, 'anna@gmail.com', 'Main Street 12', 'Berlin', 'Berlin', 'Germany', '10115'),
('James Miller', 491765432, 'james@gmail.com', 'Park Avenue 5', 'Munich', 'Bavaria', 'Germany', '80331');
    
insert into salesperson 
(name, store)
values
('Michael Weber', 'Berlin Store'),
('Sarah Johnson', 'Munich Store');

insert into invoices 
(date, carID, customerID, salespersonID)
VALUES
('2026-12-10', 1, 1, 1),
('2026-12-12', 2, 2, 2);

update customers 
set email = 'ppicasso@gmail.com'
where id = 3 ; 

delete from cars 
where id = 4; 

Select * from invoices 