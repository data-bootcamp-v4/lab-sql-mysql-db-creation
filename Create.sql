CREATE DATABASE IF NOT EXISTS lab_mysql;
USE lab_mysql;

DROP TABLE IF EXISTS Invoices;
DROP TABLE IF EXISTS Cars;
DROP TABLE IF EXISTS Salespersons;
DROP TABLE IF EXISTS Customers;

CREATE TABLE Cars (
    id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(17) NOT NULL,
    Manufacturer VARCHAR(50) NOT NULL,
    Model VARCHAR(50) NOT NULL,
    M_Year INT,
    Color VARCHAR(20)
);

CREATE TABLE Salespersons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Staff_ID VARCHAR(10) NOT NULL,
    Staff_Name VARCHAR(50) NOT NULL,
    Store VARCHAR(50)
);

CREATE TABLE Customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Customer_ID VARCHAR(20) NOT NULL,
    Customer_Name VARCHAR(50) NOT NULL,
    Customer_Phone VARCHAR(25),
    Customer_Email VARCHAR(100),
    Customer_Address VARCHAR(100),
    Customer_City VARCHAR(50),
    Customer_State VARCHAR(50),
    Customer_Country VARCHAR(50),
    Customer_Zip VARCHAR(10)
);

CREATE TABLE Invoices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Invoice_Number VARCHAR(30) NOT NULL,
    Invoice_Date DATE NOT NULL,
    car_id INT NOT NULL,
    customer_id INT NOT NULL,
    salesperson_id INT NOT NULL,
    FOREIGN KEY (car_id) REFERENCES Cars(id),
    FOREIGN KEY (customer_id) REFERENCES Customers(id),
    FOREIGN KEY (salesperson_id) REFERENCES Salespersons(id)
);