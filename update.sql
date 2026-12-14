USE lab_mysql;

-- Disable safe update mode (needed because we filter by name, not by primary key)
SET SQL_SAFE_UPDATES = 0;

-- Update the email addresses of the three customers
UPDATE Customers
SET Customer_Email = 'ppicasso@gmail.com'
WHERE Customer_Name = 'Pablo Picasso';

UPDATE Customers
SET Customer_Email = 'lincoln@us.gov'
WHERE Customer_Name = 'Abraham Lincoln';

UPDATE Customers
SET Customer_Email = 'hello@napoleon.me'
WHERE Customer_Name = 'Napoléon Bonaparte';

-- Re-enable safe update mode
SET SQL_SAFE_UPDATES = 1;

-- Check the result
SELECT id, Customer_Name, Customer_Email FROM Customers;