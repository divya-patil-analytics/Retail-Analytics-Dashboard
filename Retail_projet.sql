create database Retail_project;
use project;
select * from orders
limit 5;
select * from departments
limit 5;
select * from orders_products
limit 5;
select * from products
limit 5;

Alter table departments rename column ï»¿department_id to department_id;
Alter table orders  rename column ï»¿department_id to order_id;
Alter table orders_products rename column ï»¿order_id to order_id;
Alter table products rename column ï»¿product_id to product_id;

select COUNT(order_id) As Total_orders 
from orders;
select COUNT(*) AS Total_product from products;

SELECT p.product_name,
COUNT(op.product_id) AS total_orders
FROM orders_products op
JOIN products p
ON op.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_orders DESC
LIMIT 10;

SELECT d.department,
    COUNT(op.product_id) AS total_orders
FROM orders_products op
JOIN products p
ON op.product_id = p.product_id
JOIN departments d
ON p.department_id = d.order_id
GROUP BY d.department
ORDER BY total_orders DESC;

SELECT order_hour_of_day,
COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_hour_of_day
ORDER BY total_orders DESC;

SELECT p.product_name,
COUNT(op.product_id) AS total_orders
FROM orders_products op
JOIN products p
ON op.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_orders DESC
LIMIT 10;

SELECT order_hour_of_day,
COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_hour_of_day
ORDER BY total_orders DESC;

SELECT reordered,
COUNT(*) AS total_products
FROM orders_products
GROUP BY reordered;

SELECT order_dow,
COUNT(*) AS total_orders
FROM orders
GROUP BY order_dow
ORDER BY order_dow;

SELECT user_id,
COUNT(order_id) AS total_orders
FROM orders
GROUP BY user_id
ORDER BY total_orders DESC
LIMIT 10;