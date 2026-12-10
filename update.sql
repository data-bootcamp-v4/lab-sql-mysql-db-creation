-- Select the database
USE lab_mysql;

-- Store and temporarily disable safe update mode
SET @previous_safe_updates = @@SQL_SAFE_UPDATES;
SET SQL_SAFE_UPDATES = 0;

-- Update Pablo Picasso's email address
UPDATE customers
SET cust_email = 'ppicasso@gmail.com'
WHERE cust_id = 10001;

-- Update Abraham Lincoln's email address
UPDATE customers
SET cust_email = 'lincoln@us.gov'
WHERE cust_id = 20001;

-- Update Napoléon Bonaparte's email address
UPDATE customers
SET cust_email = 'hello@napoleon.me'
WHERE cust_id = 30001;

-- Restore the previous safe update setting
SET SQL_SAFE_UPDATES = @previous_safe_updates;