--Show all orders with the customer's full name.
select o.id, o.customer_id, o.order_date, concat(c.first_name ,' ', c.last_name) as full_name from orders as o
join customers as c on o.customer_id = c.id;

/*
List each ordered product with:
product name
quantity
order date
*/
select p.name, oi.quantity, o.order_date from products as p
join order_items as oi on p.id = oi.product_id
join orders as o on oi.order_id = o.id;

--Show how many total items each customer purchased.
select c.id, c.first_name, c.last_name, c.email, c.city, sum(oi.quantity) from customers as c
join orders as o on c.id = o.customer_id
join order_items as oi on o.id = oi.order_id
group by c.id, c.first_name, c.last_name, c.email, c.city;

/*
Calculate total amount spent by each customer
(price × quantity)
*/
select c.id, c.first_name, c.last_name, c.email, c.city, sum(oi.quantity * oi.price)  from customers as c
join orders as o on c.id = o.customer_id
join order_items as oi on o.id = oi.order_id
group by c.id, c.first_name, c.last_name, c.email, c.city;

--Show all orders (with product details) placed in 2024.
select o.id, o.customer_id, o.order_date, p.id, p.name, p.category, p.price from orders as o
join order_items as oi on o.id = oi.order_id
join products as p on oi.product_id = p.id
where year(o.order_date) = 2024;

--Show customers who have never placed an order.!
select c.id, c.first_name, c.last_name, c.email, c.city from customers as c
left join orders as o on c.id = o.customer_id
where o.id is null;

--Find the top 5 customers by total items purchased.!
select c.id, c.first_name, c.last_name, c.email, c.city, sum(oi.quantity) from customers as c
join orders as o on c.id = o.customer_id
join order_items as oi on o.id = oi.order_id
group by c.id, c.first_name, c.last_name, c.email, c.city
order by sum(oi.quantity) desc limit 5;