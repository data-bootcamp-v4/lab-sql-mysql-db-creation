CREATE DATABASE IF NOT EXISTS car_dealership;

USE car_dealership;

DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS cars;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS salespersons;

CREATE TABLE cars (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vin VARCHAR(17) NOT NULL,
    manufacturer VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    year INT NOT NULL,
    color VARCHAR(50) NOT NULL
);

CREATE TABLE customers (
id INT AUTO_INCREMENT PRIMARY KEY,
cust_id INT UNIQUE NOT NULL,
cust_name VARCHAR(100) NOT NULL,
cust_phone VARCHAR(30),
cust_email VARCHAR(100),
cust_address VARCHAR(150),
cust_city VARCHAR(50),
cust_state VARCHAR(50),
cust_country VARCHAR(50),
cust_zipcode VARCHAR(20)
);

CREATE TABLE salespersons (
id INT AUTO_INCREMENT PRIMARY KEY,
staff_id VARCHAR(5) UNIQUE NOT NULL,
name VARCHAR(100) NOT NULL,
store VARCHAR(100) NOT NULL
);

CREATE TABLE invoices (
id INT AUTO_INCREMENT PRIMARY KEY,
invoice_number INT UNIQUE NOT NULL,
date DATE NOT NULL,
car INT UNIQUE NOT NULL,
customer INT NOT NULL, 
salesperson INT NOT NULL,

FOREIGN KEY (car) REFERENCES cars(id), 
FOREIGN KEY (customer) REFERENCES customers(id),
FOREIGN KEY (salesperson) REFERENCES salespersons(id)
);

SHOW TABLES;
