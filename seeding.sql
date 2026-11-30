INSERT INTO Manufacturer(Manufacturer_ID, Manufacturer_Name)
VALUES(1, 'PEUGEOT'), (2, 'RENAULT'), (3, 'CITROEN');
INSERT INTO Cars(ID_Car, Manufacturer_Name, Modelcar,Price)
VALUES(1,'PEUGEOT','2008',10000), (2, 'RENAULT', 'CLIO',12000), (3,'CITROEN', 'C3',13000);
INSERT INTO Customers (Customer_id, Customer_FirstName , Customer_LastName , Customer_Phone_number , Customer_email , Customer_address , Customer_city , Customer_state , Customer_Country ,Customer_zip_code )
VALUES(1,'Matthieu','MONDAIN','0169445595','mattmond1@hotmail.com','16 rue des lilas','Savigny sur Orge','Essonne', 'France', 91600),
 (2, 'Marie', 'Bonnet','0000000000','mariebonnet@club-internet.fr','20 rue Victor Bart', 'Versailles','Yvelines', 'France', 78000),
 (3,'Ali', 'Baba', '0101010101', 'alibaba@yahoo.com','La cave', 'Adis Abeba', 'Ethiopie', 'africa', 00000);
INSERT INTO Salespersons (Salesperson_ID, Salesperson_Name, Salesperson_Store, Salesperson_Adress, 
Salesperson_Zip, Salesperson_City, Salesperson_State, Salesperson_Country)
VALUES(01,'Jerome','Paris','18 rue du Mail', '77000', 'Melun','Seine et Marne','France'),
(02,'Sabrina','Marseille','13 la Canebière','13000', 'Marseille', 'Bouche du Rhone', 'France'),
(03,'Marina', 'Bordeaux','19 Place du raliement','49000', 'Angers', 'Maine et Loire', 'France');
INSERT INTO Invoices ( Invoice_number, Invoice_date, Invoice_ID_Car, Invoice_Salespersons_ID,
 Invoice_Customer_ID, Invoice_Customer_FirstName, Invoice_Customer_LastName, 
Invoice_VIN,Invoice_Price, Invoice_Qty)
VALUES(20260101,'2026-01-02',1,01,1,'Matthieu','Mondain',9999,10000,1),(20260102,'2026-01-02',2,01,2,'Marie','Bonnet',8888,12000,2),
(20260201,'2026-03-28',3,03,3,'Ali','Baba',7090,13000,1);
INSERT INTO Specific_car (VIN, ID_Car,
 Registration_number, Registration_date, Color )
 VALUES(9999,01,23,'2026-01-01','Blanc'),(8888,02,34,'2026-01-01','Noir'),(7090,03,44,'2026-03-28','Rouge');
INSERT INTO City (Zip_code, City_Name, City_State)
VALUES(77000,'Melun','Seine et Marne'),(49000,'Angers','Maine et Loire'),(13000,'Marseille','Bouche du Rhone');
INSERT INTO State (id_State, State_name, State_country)
VALUES (77,'Seine et Marne','France'),(49,'Maine et Loire','France'),(13,'Bouche du Rhone','France');
INSERT INTO Country (Country_code, Country_name)
VALUES (99,'France'),(98,'Bangladesh'),(97,'Uruguay');
INSERT INTO Store (Store_ID, Store_Name, Store_Address, Store_City, Store_Zip,
 Store_State, Store_Country, Store_Phone)
 VALUES (01,'Paris','10 rue de Vaugirard','Paris',75005,'Seine','France','0199999999'),(02,'Marseille','5 rue Miromesnil','Marseille',13004,'Bouche du Rhone','France','0499999999'),
 (03,'Bordeaux','18 rue Charles de Gaulle','Bordeaux',33002,'Gironde','France','0599999999');
 