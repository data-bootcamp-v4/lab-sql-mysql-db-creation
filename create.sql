CREATE DATABASE IF NOT EXISTS lab_mysql;
USE lab_mysql;

DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS cars;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS salespersons;


CREATE TABLE cars (
id INT AUTO_INCREMENT PRIMARY KEY , 
vin VARCHAR (30) NOT NULL,
brand VARCHAR(20) NOT NULL,
model VARCHAR (20) NOT NULL,
year YEAR,
color VARCHAR (10)
); 

CREATE TABLE customers (
id INT AUTO_INCREMENT PRIMARY KEY ,
customer_id VARCHAR (30) UNIQUE NOT NULL,
name  VARCHAR (30) NOT NULL, 
phone VARCHAR (30) NOT NULL,
email VARCHAR (50) NOT NULL,
address VARCHAR (50),
city VARCHAR (20),
state VARCHAR(20),
country VARCHAR (20),
postalcode VARCHAR(15)
);



CREATE TABLE salespersons(
id INT AUTO_INCREMENT PRIMARY KEY ,
staff_id VARCHAR (50) UNIQUE NOT NULL,
name  VARCHAR (30) NOT NULL, 
store VARCHAR(30));



CREATE TABLE invoices( 
id INT AUTO_INCREMENT PRIMARY KEY ,
invoice_number VARCHAR (50) UNIQUE NOT NULL,
date DATE NOT NULL,
price DECIMAL (10,2) ,
car_id INT NOT NULL,
customer_id INT NOT NULL,
salesperson_id INT NOT NULL,
FOREIGN KEY (car_id) REFERENCES cars(id),
FOREIGN KEY (customer_id ) REFERENCES customers(id),
FOREIGN KEY (salesperson_id ) REFERENCES salespersons(id)
);




