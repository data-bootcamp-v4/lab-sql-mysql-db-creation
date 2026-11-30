CREATE DATABASE IF NOT EXISTS lab_mysql;

USE lab_mysql;
CREATE TABLE Manufacturer(Manufacturer_ID INTEGER(20), Manufacturer_Name VARCHAR(20));
CREATE TABLE Cars(ID_Car VARCHAR(20), Manufacturer_Name VARCHAR(20), Modelcar VARCHAR(20));
CREATE TABLE Customers (Customer_id integer(20), Customer_FirstName VARCHAR(20), Customer_LastName VARCHAR(20), Customer_Phone_number VARCHAR(20), Customer_email VARCHAR(50), Customer_address VARCHAR(50), Customer_city VARCHAR(20), Customer_state VARCHAR (20), Customer_Country VARCHAR (20), Customer_zip_code INTEGER (20));
CREATE TABLE Salespersons (Salesperson_ID INTEGER(20), Salesperson_Name VARCHAR(50), Salesperson_Store VARCHAR(20), Salesperson_Adress VARCHAR(50), 
Salesperson_Zip VARCHAR(20), Salesperson_City VARCHAR (20), Salesperson_State VARCHAR(20), Salesperson_Country VARCHAR(20));
CREATE TABLE Invoices ( Invoice_number VARCHAR(20), Invoice_date DATE, Invoice_ID_Car VARCHAR(20), Invoice_Salespersons_ID INTEGER(20),
 Invoice_Customer_ID INTEGER(20), Invoice_Customer_FirstName VARCHAR(20), Invoice_Customer_LastName VARCHAR(20), 
Invoice_VIN INTEGER(20));
CREATE TABLE Specific_car (VIN INTEGER(20), ID_Car INTEGER (20), Registration_number INTEGER(20), Registration_date DATE, Color VARCHAR(20));
CREATE TABLE City (Zip_code INTEGER(20), City_Name VARCHAR(20), City_State VARCHAR(20));
CREATE TABLE State (id_State INTEGER(20), State_name VARCHAR(20), State_country VARCHAR(20));
CREATE TABLE Country (Country_code INTEGER(20), Country_name VARCHAR(20)); 
CREATE TABLE Store (Store_ID INTEGER(20), Store_Name VARCHAR(20), Store_Address VARCHAR(50), Store_City VARCHAR(20), Store_Zip INTEGER(20),
 Store_State VARCHAR(20), Store_Country VARCHAR(20), Store_Phone VARCHAR(20));
 ALTER TABLE cars ADD Price INTEGER(20);
 ALTER TABLE Invoices ADD (Invoice_Price INTEGER(20), Invoice_Qty INTEGER(20));

SHOW TABLES;