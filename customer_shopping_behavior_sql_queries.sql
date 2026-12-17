--total revenue male vs female
select gender, sum(purchase_amount) as revenue from customers
group by gender


--customers who used dicount butstill spent more than average purchase amount
select customer_id, purchase_amount from customers
where discount_applied = 'Yes' and purchase_amount > (select avg(purchase_amount) from customers)

--top 5 products with average review rating
select item_purchased, round(avg(review_rating::numeric),2) from customers 
group by item_purchased
order by avg(review_rating) desc limit 5

--comparing average purchase amount between standard and express shipping
select shipping_type, round(avg(purchase_amount),2) from customers
where shipping_type ='Standard' or shipping_type ='Express'
group by shipping_type

--compare average spent and total revenue between subscribed and non-subscribed customers
select subscription_status, round(avg(purchase_amount),2) as average, sum(purchase_amount) as total from customers
group by subscription_status

--5 products with the highest percentage of purchases with discount
select item_purchased, 
(100 * sum(case when discount_applied = 'Yes' then 1 else 0 end)/count(*)) as rate from customers
group by item_purchased
order by rate desc limit 5

--segment customers into new, returning and loyal based pn their total numberof previous purchases and show the count ofeach segment
with customer_type as(
select customer_id, previous_purchases,
case
	when previous_purchases =1 then 'New'
	when previous_purchases between 2 and 10 then 'Returning'
	else 'Loyal'
	end as customer_segment
from customers)

select customer_segment,count(*) 
from customer_type
group by customer_segment
 
--top 3 most purchased products in each category
with item_count as(
select category, item_purchased, count(customer_id) as total_orders,
row_number() over(partition by category order by count(customer_id) desc) as item_rank from customers
group by category, item_purchased
)

select item_rank, category, item_purchased, total_orders
from item_count
where item_rank <=3

--are customers who are repeat buyer(more than 5 purchases) also likely to susbsribe
select subscription_status,count(customer_id) as buyers from customers
where previous_purchases >5
group by subscription_status

--revenue contribution by age group
select age_group, sum(purchase_amount) as revenue from customers
group by age_group
order by revenue desc







