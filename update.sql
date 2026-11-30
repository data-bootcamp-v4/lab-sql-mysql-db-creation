INSERT INTO Customers (Customer_id, Customer_FirstName , Customer_LastName , Customer_Phone_number , Customer_email , Customer_address , Customer_city , Customer_state , Customer_Country ,Customer_zip_code )
VALUES(4,'Pablo','Picasso','0169445596','picasso@gmail.com','65 rue Leon Blum','Savigny sur Orge','Essonne', 'France', 91600),
 (5, 'Abraham', 'Lincoln','0200000000','incoln@us.gov','30 rue Victor Bart', 'Versailles','Yvelines', 'France', 78000),
 (6,'Napoléon', 'Bonaparte', '0101010101', 'ello@napoleon.me','La cave', 'Adis Abeba', 'Ethiopie', 'africa', 00000);
INSERT INTO Specific_car (VIN, ID_Car,
 Registration_number, Registration_date, Color )
 VALUES(7777,04,24,'2026-01-18','Gris'),(7777,05,24,'2026-01-18','Gris');
Update Customers SET Customer_email ='ppicasso@gmail.com' where Customer_id = 4 ; 
Update Customers SET Customer_email ='lincoln@us.gov' where Customer_id = 5 ;
Update Customers SET Customer_email ='hello@napoleon.me' where Customer_id = 6 ;
