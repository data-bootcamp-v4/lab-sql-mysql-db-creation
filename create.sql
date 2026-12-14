Create database if not exists lab_mysql;

Use lab_mysql;

Drop table if exists cars;

Create table cars(
id int auto_increment primary key not null,
vin varchar(17) unique not null, 
manufacturer varchar(50) not null,
model varchar(50) not null,
year year not null,
color varchar(30)
);

Drop table if exists salespersons;

Create table salespersons(
id int auto_increment primary key not null, 
staff_id varchar(20) unique not null, 
name varchar(100) not null,
store varchar(50) not null
);

Drop table if exists customers;

Create table customers(
id int auto_increment primary key not null,
customer_id varchar(20) unique not null,
name varchar(100) not null,
phone_number varchar(20) not null,
email varchar(100),
address varchar(100) not null,
city varchar(100) not null,
state_province varchar(100) not null,
country varchar(100) not null,
zip_code varchar(20) not null

);

DROP TABLE IF EXISTS invoices;

Create table invoices(
id int auto_increment primary key not null,
invoice_number varchar(20) unique not null,
invoice_date date not null,
car_id int unique not null,
customer_id int not null,
salesperson_id int not null,
FOREIGN KEY (car_id) REFERENCES cars(id),
FOREIGN KEY (customer_id) REFERENCES customers(id),
FOREIGN KEY (salesperson_id) REFERENCES salespersons(id)
);




