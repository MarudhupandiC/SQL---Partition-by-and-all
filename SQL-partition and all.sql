-- use sakila

-- ROUND, DENSE_RANK, ROW_NUMBER:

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

-- select round(15.1254, 2)
-- select round(67.12976632554, 3)
-- select round(14.598745652558, 7)

-- select customer_id, amount, 
-- row_number() over(partition by customer_id
-- order by amount desc) as rank_one from payment

-- select* from payment
-- select payment_id, amount,
-- row_number() over(partition by payment_id
-- order by amount desc) as money from payment

-- select * from customer
-- select first_name, last_name, address_id,
-- row_number() over(partition by address_id 
-- order by customer_id) as rank_wise
-- from customer

-- select customer_id, amount,
-- dense_rank() over(partition by customer_id 
-- order by amount desc) as dense_rankie 
-- from payment

-- select * from customer
-- select first_name, last_name, address_id, 
-- row_number() over(partition by address_id
-- order by customer_id) as rankieee
-- from customer

-- select * from payment
-- select customer_id, amount, 
-- dense_rank() over(partition by rental_id
-- order by amount asc) as rankiee
-- from payment

-- select * from customer
-- select customer_id, store_id,
-- dense_rank()
-- over(partition by customer_id
-- order by store_id) as wisee
-- from customer

-- select 
-- first_name, 
-- last_name,
-- sum(payment.amount) as total_amount,
-- rank() over(order by sum(payment.amount) desc) as rankiee
-- from customer 
-- join payment 
-- on customer.customer_id = payment.customer_id
-- group by first_name, last_name
-- order by total_amount desc
-- limit 10

-- select
-- first_name,
-- last_name,
-- sum(payment.amount) as total_paid,
-- rank() over(order by sum(payment.amount) desc) as toppiee
-- from customer 
-- join payment
-- on customer.customer_id = payment.customer_id
-- group by first_name, last_name
-- order by total_paid desc 
-- limit 5

-- select
-- concat(first_name, '' , last_name) as customer_name,
-- sum(payment.amount) as total_amount,
-- rank() over(order by sum(payment.amount) desc) as toppiee
-- from customer
-- join payment
-- on customer.customer_id = payment.customer_id 
-- group by customer_name
-- order by total_amount desc

-- select 
-- concat(first_name, '' , last_name) as customer_name,
-- sum(payment.amount) as sum_amount,
-- rank() over(order by sum(payment.amount) desc) as rankiee
-- from customer
-- join payment
-- on customer.customer_id = payment.customer_id
-- group by customer_name
-- order by sum_amount desc

-- select * from film

-- select 
-- concat(first_name, '', last_name) as customer_name,
-- sum(film.rental_rate) as total_rental,
-- rank() over(order by sum(film.rental_rate) desc) as toppiee
-- from customer
-- join film
-- on customer.customer_id = film.film_id
-- group by customer_name
-- order by total_rental desc 
-- limit 5


-- CTE (Common Table Expression):

-- with ranked_customers as(
-- select 
-- concat(first_name, '', last_name) as customer_name,
-- store_id,
-- sum(payment.amount) as total_paid,
-- rank() over(partition by store_id
-- order by sum(payment.amount) desc) as within_rank
-- from customer
-- join payment
-- on customer.customer_id = payment.customer_id
-- group by customer_name, store_id
-- ) 
-- select * from ranked_customers
-- where within_rank <= 3
-- order by store_id

-- with ranked_customers as(
-- select
-- concat(first_name,'', last_name) as customer_name,
-- store_id,
-- sum(payment.amount) as total_amount,
-- rank() over(partition by store_id
-- order by sum(payment.amount) desc) as rank_wise
-- from customer
-- join payment
-- on customer.customer_id = payment.customer_id
-- group by customer_name, store_id
-- ) 
-- select * from ranked_customers
-- where rank_wise <= 5
-- order by store_id

-- with ranked_customers as(
-- select 
-- concat(first_name,'', last_name) as customer_name,
-- store_id,
-- sum(payment.amount) as total_amount,
-- rank() over(partition by store_id
-- order by sum(payment.amount)desc) as rank_wise
-- from customer
-- join payment
-- on customer.customer_id = payment.customer_id
-- group by customer_name, store_id
-- )
-- select * from ranked_customers
-- where rank_wise <= 4
-- order by store_id

-- with customer_spending as(
-- select concat(customer.first_name,'', customer.last_name) as customer_name,
-- staff.store_id,
-- date_format('month', payment.payment_date) as month,
-- sum(payment.amount) as totao_spent,
-- rank() over(partition by store_id,date_format('month',payment.payment_date)
-- order by sum(payment.amount) desc
-- ) as rank_in_store_month
-- from customer
-- join payment 
-- on customer.customer_id = payment.customer_id
-- join staff
-- on payment.staff_id = staff.staff_id
-- group by customer_name, staff.store_id,date_format('month', payment.payment_date)
-- )
-- select * from customer_spending
-- where rank_in_store_month <= 3
-- order by store_id, month,rank_in_store_month

with ranked_customers as(
select 
concat(first_name,'',last_name) as customer_name,
store_id,
sum(payment.amount) as total_amount,
rank() over( partition by store_id
order by sum(payment.amount)desc) as rankiee
from customer
join payment 
on customer.customer_id = payment.customer_id
group by customer_name, store_id
)
select * from ranked_customers
where rankiee <= 3
order by store_id 