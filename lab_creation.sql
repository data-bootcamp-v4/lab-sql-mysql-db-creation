use lab_creation;
create table cars (vin_car int primary key);
alter table cars
add column manufacturer varchar(100),
add column model varchar(100),
add column year varchar(100),
add column color varchar(100),
add column inventory varchar(100);
 
create table customers (customer_id int primary key);
alter table customers
add column name varchar(100),
add column phone_number varchar (100),
add column email varchar (100),
add column adress varchar(100),
add column city varchar(100),
add column state_province varchar(100),
add column country varchar (100),
add column zip_postalcode varchar(100);

create table salespersons (staff_id int primary key);
alter table salespersons
add column name varchar(100),
add column store varchar(100);

create table invoices (invoice_number int primary key);
alter table invoices
add column date varchar(100),
add column car varchar(100),
add column customer varchar(100),
add column salesperson_carsale varchar(100);


SHOW TABLES FROM lab_creation;

