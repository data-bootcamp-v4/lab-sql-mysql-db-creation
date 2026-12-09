-- Select the database
USE lab_mysql;

-- Update Pablo Picasso's email address
UPDATE customers
SET cust_email = 'ppicasso@gmail.com'
WHERE id = 1;

-- Update Abraham Lincoln's email address
UPDATE customers
SET cust_email = 'lincoln@us.gov'
WHERE id = 2;

-- Update Napoléon Bonaparte's email address
UPDATE customers
SET cust_email = 'hello@napoleon.me'
WHERE id = 3;