CREATE DATABASE IF NOT EXISTS lab_mysql;

USE lab_mysql;

DROP TABLE IF EXISTS cars;

CREATE TABLE cars(
	id INT AUTO_INCREMENT UNIQUE,
    VIN VARCHAR (50) PRIMARY KEY UNIQUE,
    manufacturer VARCHAR (50),
    model VARCHAR (50),
    year_ INT,
    color VARCHAR (50)
);
    
DROP TABLE IF EXISTS customers;

CREATE TABLE customers(
	id INT AUTO_INCREMENT UNIQUE,
    customer_ID VARCHAR (50) PRIMARY KEY UNIQUE,
    name_ VARCHAR (50),
    phone_number VARCHAR (50),
    email VARCHAR (50),
    address VARCHAR (50),
    city VARCHAR (50),
    state_province VARCHAR (50),
    country VARCHAR (50),
    zip_postalcode VARCHAR (50)
);

DROP TABLE IF EXISTS salespersons;

CREATE TABLE salespersons(
	id INT AUTO_INCREMENT UNIQUE,
    staff_ID VARCHAR (50) PRIMARY KEY UNIQUE,
    name_ VARCHAR (50),
    store VARCHAR (50)
);

DROP TABLE IF EXISTS invoices;

CREATE TABLE invoices(
	id INT AUTO_INCREMENT UNIQUE,
    invoice_number INT PRIMARY KEY UNIQUE,
    date_ DATE,
    car VARCHAR (50),
        FOREIGN KEY (car) REFERENCES cars(VIN),
    customer VARCHAR (50),
		FOREIGN KEY (customer) REFERENCES customers(customer_id),
    salesperson VARCHAR (50),
		FOREIGN KEY (salesperson) REFERENCES salespersons(staff_ID)
);

SELECT * FROM cars;

SELECT * FROM customers;

SELECT * FROM salespersons;

SELECT * FROM invoices;


