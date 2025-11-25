use olist_dump;

show tables;
select * from customers;
select * from geolocation;
select * from order_items;
select * from orders;
select * from order_payments;
select * from order_reviews;
select * from products;

-- distinct customers:

select count(distinct(customer_id)) from customers;
select count(distinct(customer_unique_id))*0.2 from customers;

-- customer revenue pareto:
select c.customer_unique_id, sum(oi.price + oi. freight_value) as customer_revenue 
from customers c left join orders o on c.customer_id=o.customer_id 
inner join order_items oi on oi.order_id=o.order_id 
group by c.customer_unique_id
order by customer_revenue desc;



-- product pareto:
select count(distinct(product_category_name)) from products;

-- product-category revenue pareto:
select p.product_category_name, sum(oi.price + oi. freight_value) as product_revenue 
from products p left join order_items oi on p.product_id=oi.product_id 
group by p.product_category_name
order by product_revenue desc;


-- seller pareto:
select count((seller_id)) from sellers;
select count((seller_id))*0.2 from sellers;

-- seller revenue pareto:
select s.seller_id, sum(oi.price + oi. freight_value) as seller_revenue 
from sellers s left join order_items oi on s.seller_id=oi.seller_id 
group by s.seller_id
order by seller_revenue desc;


-- time based pareto:
select month(date(o.order_delivered_customer_date)), sum(oi.price + oi. freight_value) as monthwise_revenue 
from orders o inner join order_items oi on o.order_id=oi.order_id 
group by month(date(o.order_delivered_customer_date))
order by monthwise_revenue desc;


-- payment method pareto:
select op.payment_type, sum(oi.price + oi. freight_value) as payment_wise_revenue
from order_payments op left join orders o on op.order_id=o.order_id
left join order_items oi on oi.order_id=o.order_id
group by op.payment_type
order by payment_wise_revenue desc;

-- customer ordercount pareto:
select c.customer_unique_id, count(o.order_id) as customer_orders 
from customers c left join orders o on c.customer_id=o.customer_id 
group by c.customer_unique_id
order by customer_orders desc;

-- 

-- customer order_review contribution pareto:
select c.customer_unique_id, count(orr.review_id) as total_reviews 
from customers c left join orders o on c.customer_id=o.customer_id 
left join order_reviews orr on orr.order_id=o.order_id 
group by c.customer_unique_id
order by total_reviews desc;

-- product category return/refund pareto:
select p.product_category_name, count(o.order_id) as total_returns_refunds
from products p inner join order_items oi on p.product_id=oi.product_id
inner join orders o on oi.order_id=o.order_id
where o.order_status in ("canceled", "unavailable")
group by p.product_category_name
order by total_returns_refunds desc;
