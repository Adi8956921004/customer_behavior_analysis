
select 
count(*) as total_orders ,
sum(purchase_amount) as total_revenue,
round(avg(purchase_amount)) as average_purchase_amount,
min(purchase_amount) as min_purchase,
max(purchase_amount) as max_purchase
from customer

select category, 
count(*) AS purchase_records,
sum(purchase_amount) as total_amount,
round(avg(purchase_amount), 2) As avg_purchase_amount,
round(
100.0 * sum(purchase_amount) / sum(sum(purchase_amount)) over()
, 2) as amount_percentage
from customer
group by category
order by total_amount desc

select * from customer

Select season , 
count(*) As purchase_records,
sum(purchase_amount) as total_amount,
Round(avg(purchase_amount),2) as avg_purchase_amount
from customer
where category = 'Clothing'
group by season
order by total_amount desc

select season, 
gender ,
count(*) as purchase_records,
sum(purchase_amount) as total_amount,
round(avg(purchase_amount),2) as avg_purchase
from customer
where category = 'Clothing'
group by season , gender
order by season , gender


select gender, 
size,
count(*) as purchase_records,
round(avg(purchase_amount), 2) as avg_purchase,
max(purchase_amount) as max_purchase
from customer
where category = 'Clothing'
group by gender , size
order by gender , avg_purchase desc


SELECT
    season,
    size,
    COUNT(*) AS purchase_records,
    ROUND(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER (PARTITION BY season),
        2
    ) AS size_percentage
FROM customer
WHERE category = 'Clothing'
GROUP BY season, size
ORDER BY season, purchase_records DESC;

select discount_applied,
count(*) as purchase_records,
round(avg(purchase_amount),2) as avg_purchase_amount,
sum(purchase_amount) as total_amount
from customer
group by discount_applied
order by discount_applied

select category, discount_applied,
count(*) as purchase_records,
round(avg(purchase_amount),2) as avg_purchase,
sum(purchase_amount) as total_amount
from customer
group by category , discount_applied
order by category  , discount_applied

SELECT
    gender,
    discount_applied,
    COUNT(*) AS purchase_records,
    ROUND(AVG(purchase_amount), 2) AS avg_purchase_amount
FROM customer
WHERE category = 'Footwear'
GROUP BY gender, discount_applied
ORDER BY gender, discount_applied

select 
season, 
discount_applied, 
count(*) as purchase_records,
round(avg(purchase_amount),2) as avg_purchase
from customer
where category = 'Footwear' AND gender ='Male'
Group by season , discount_applied
order by season , discount_applied

select season ,
discount_applied,
count(*) as purchase_records,
MIN(purchase_amount) as min_purchase,
PERCENTILE_CONT(0.5)WITHIN GROUP (ORDER BY purchase_amount) AS median_purchase,
MAX(purchase_amount) AS max_purchase
from customer
where category = 'Footwear'
and gender = 'Male'
Group by season , discount_applied
order by season , discount_applied

select gender , sum(purchase_amount) as revenue
from customer
group by gender

select customer_id , purchase_amount
from customer 
where discount_applied = 'Yes' and purchase_amount >= (select avg(purchase_amount) from customer)

select item_purchased , round(avg(review_rating:: numeric),2) as Average_product_rating
from customer
group by item_purchased
order by Average_product_rating Desc limit 5


select shipping_type, round(AVG(purchase_amount),2)
from customer 
where shipping_type in ('Standard' , 'Express')
group by shipping_type

select subscription_status,
count(*) as total_customers,
round(avg(purchase_amount),2) as avg_spend,
sum(purchase_amount) as total_revenue
from customer 
group by subscription_status
order by subscription_status

select item_purchased,
Round(100 * Sum(case when discount_applied = 'Yes' then 1 else 0 END)/count(*) , 2) as discount_rate 
from customer
group by item_purchased
order by discount_rate desc
limit 5;

with customer_type as (
select customer_id  , previous_purchases, 
CASE
	When previous_purchases = 1 Then 'New'
	When previous_purchases Between 2 and 10 then 'Returning'
	else 'Loyal'
End as customer_segment
from customer
)

select customer_segment , count(*)
from customer_type
group by customer_segment
order by customer_segment;

with item_counts as (
select category,
item_purchased,
count(*) as total_orders,
ROW_NUMBER() over (partition by category  order by count(*) desc) as item_rank
from customer
group by category , item_purchased)

select item_rank , category , item_purchased , total_orders
from item_counts 
where item_rank <= 3;

select subscription_status , count(*) as repeat_buyers
from customer
where previous_purchases> 5
group by subscription_status


select age_group, 
sum(purchase_amount) as total_revenue
from customer
group by age_group
order by total_revenue DESC
 