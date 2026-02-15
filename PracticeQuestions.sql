CREATE DATABASE shop;
USE shop;
select * from customers;

-- Basic Queries 
--  Questions 
-- 1. List all unique cities where customers are located.
select distinct customer_city from customers;

-- 2. Count the number of orders placed in 2017.
select count(order_id) as OrdersIn2017 from orders 
where year(order_purchase_timestamp) = 2017;

-- 3. Find the total sales per category.
select upper(products.product_category) category, 
round(sum(payments.payment_value),2) sales 
from products join order_items 
on products.product_id = order_items.product_id
join payments 
on payments.order_id = order_items.order_id
group by category;

-- 4. Calculate the percentage of orders that were paid in installments.
select ((sum(case when payment_installments >= 1 then 1
else 0 end))/count(*))*100 from payments;

-- 5. Count the number of customers from each state. 
select customer_state ,count(customer_id) as numberOfCustomer
from customers group by customer_state;


-- Intermediate Queries
-- 1. Calculate the number of orders per month in 2018.
select monthname(order_purchase_timestamp) months, count(order_id) order_count
from orders where year(order_purchase_timestamp) = 2018
group by months;

-- 2. Find the average number of products per order, grouped by customer city.
with count_per_order as 
(select orders.order_id, orders.customer_id, count(order_items.order_id) as oc
from orders join order_items
on orders.order_id = order_items.order_id
group by orders.order_id, orders.customer_id)

select customers.customer_city, round(avg(count_per_order.oc),2) average_orders
from customers join count_per_order
on customers.customer_id = count_per_order.customer_id
group by customers.customer_city order by average_orders desc
