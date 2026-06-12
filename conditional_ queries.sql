--Find all products with price > 50.
select * from products
where price > 50;

--Get all customers from the city 'Baku'.
select * from customers
where city = 'Baku';

--Find products in the category 'Electronics'.
select * from products
where category = 'electronics';

--Show orders created after '2024-01-01'.
select * from orders
where order_date > '2024-01-01';

--List customers whose email ends with '@gmail.com'.
select * from customers
where email like '%@gmail.com';

--Products priced between 20 and 80.
select * from products
where between 20 and 80;

--Products not in category 'Clothing'.
select * from products
where category not in ('Clothing');