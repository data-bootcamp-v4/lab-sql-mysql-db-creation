USE lab_mysql;

select * from customers;

update customers
set email = "ppicasso@gmail.com"
where customer_id = 10001;

update customers
set email = "lincoln@us.gov"
where customer_id = 20001;

update customers
set email = "hello@napoleon.me"
where customer_id = 30001;

select * from customers;