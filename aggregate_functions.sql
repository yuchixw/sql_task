--Count total number of products.
select count(*) from products;

--Calculate average product price.
select avg(prices) from products;

--Count total number of customers.
select count(*) from customers;

--Sum the quantities of all sold items.
select sum(quantity) from order_items;

--Count how many orders each customer made.
select customer_id, count(id) from orders group by customer_id;

--Find the highest priced product.
select max(price) from products;

--Count how many products belong to each category.
select category, count(id) from products group by category;