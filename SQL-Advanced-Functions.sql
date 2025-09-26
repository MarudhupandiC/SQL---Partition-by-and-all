-- use sakila

-- ROUND, DENSE_RANK, ROW_NUMBER:

-- round(number, decimal_places)
-- select round(12.5487, 3)
-- select round(25.987545, 4)
-- select round(25.14572, 3)
-- select round(14.698748, 4)
-- select round(14.457, 1)
-- select round(54.479635, 2)
-- select round(98.369874125698, 5)

-- row_number() over(partition by group_column 
-- order by sort_column)
-- select customer_id, amount,
-- row_number() over(partition by customer_id
-- order by amount desc) as rank_one from payment
-- select * from payment

-- select * from customer
-- select first_name, last_name, address_id,
-- row_number() over(partition by customer_id
-- order by address_id) as rank_wise 
-- from customer

-- select * from payment
-- select customer_id, rental_id, 
-- row_number() over(partition by payment_id
-- order by rental_id desc) as rank_wise 
-- from payment


-- row_number() over(partition by group_column 
-- order by sort_column)

-- select customer_id, 
-- amount,
-- dense_rank() over(partition by customer_id 
-- order by amount desc) as dense_rankie
-- from payment

-- select * from customer
-- select customer_id,
-- store_id,
-- dense_rank ()
-- over(partition by customer_id
-- order by store_id desc) as wisee
-- from customer

-- select * from customer
-- select * from payment

-- select
-- first_name, 
-- last_name,
-- sum(payment.amount) as total_payment,
-- rank() over(order by sum(payment.amount) desc) as rankiee
-- from customer
-- join payment
-- on customer.customer_id = payment.customer_id
-- group by first_name, last_name
-- order by total_payment desc 

-- select first_name, 
-- last_name, 
-- sum(payment.amount) as total_payment,
-- rank() over(order by sum(payment.amount) desc) as rankiee 
-- from customer
-- join payment
-- on customer.customer_id = payment.customer_id
-- group by first_name, last_name
-- order by total_payment desc

-- THIS ONE WITH JOIN: for example.
-- select first_name,
--  last_name,
--  sum(payment.amount)as total_paid
--  from customer
--  join payment
--  on customer.customer_id = payment.customer_id
--  group by first_name, last_name
--  order by total_paid desc

-- select first_name,
--  last_name,
--  sum(payment.amount) as total_payment,
--  rank() over(order by sum(payment.amount) desc) as topiee
--  from customer
--  join payment
--  on customer.customer_id = payment.customer_id
--  group by first_name, last_name
--  order by total_payment desc 
--  limit 5

-- select first_name || '' || last_name as customer_name,
-- sum(payment.amount) as total_payment,
-- rank() over(order by sum(payment.amount) desc) as topiee
-- from customer
-- join payment
-- on customer.customer_id = payment.customer_id
-- group by customer_name 
-- order by total_payment desc 
-- limit 5

-- select first_name, 
-- last_name,
-- sum(payment.amount) as topiee,
-- rank() over(order by sum(payment.amount) desc) as rankie
-- from customer 
-- join payment
-- on customer.customer_id = payment.customer_id
-- group by first_name, last_name
-- order by topiee desc 
-- limit 3

-- select first_name,
-- last_name,
-- sum(payment.amount) as lowiee,
-- row_number() over(order by sum(payment.amount) asc) as rankiee
-- from customer
-- join payment
-- on customer.customer_id = payment.payment_id
-- group by first_name, last_name
-- order by lowiee asc
-- limit 5

-- select * from store
-- select first_name,
-- last_name,
-- store.store_id,
-- sum(payment.amount) as total_paid,
-- rank() over(order by sum(payment.amount) desc) as rankiee
-- from customer
-- join payment
-- on customer.customer_id = payment.customer_id
-- join store
-- on payment.payment_id = store.store_id
-- group by first_name, last_name, store.store_id
-- order by total_paid desc 
-- limit 3

-- (instead above last one, CTE as below)
-- CTE (COMMON TABLE EXPRESSION):

-- with ranked_customers as(
-- select
-- first_name,
-- last_name,
-- store_id,
-- sum(payment.amount) as total_paid,
-- rank() over(partition by store_id 
-- order by sum(payment.amount) desc) as rank_within_store
-- from customer
-- join payment
-- on customer.customer_id = payment.customer_id
-- group by first_name, last_name, store_id
-- )
-- select * from ranked_customers
-- where rank_within_store <= 3
-- order by store_id, rank_within_store

-- select * from customer

-- with ranked_customers as(
-- select 
-- first_name, 
-- last_name,
-- store_id,
-- sum(payment.amount) as total_paid,
-- rank() over(partition by store_id 
-- order by sum(payment.amount) desc) as rank_store
-- from customer
-- join payment
-- on customer.customer_id = payment.customer_id
-- group by first_name, last_name, store_id
-- )
-- select * from ranked_customers
-- where rank_store <= 3
-- order by store_id, rank_store 