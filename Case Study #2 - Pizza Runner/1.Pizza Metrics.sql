-- How many pizzas were ordered?
SELECT COUNT(*) as No_of_Pizzas 
FROM cleaned_customer_orders;

-- How many unique customer orders were made?
SELECT COUNT(DISTINCT order_id) AS unique_customer_order
FROM cleaned_customer_orders;

-- How many successful orders were delivered by each runner?
select 
	runner_id,
	count(*) as successful_order
from cleaned_runner_orders
where cancellation is NULL
group by runner_id;


-- How many of each type of pizza was delivered?
SELECT
  c.pizza_id,
  COUNT(*) AS no_of_pizzas
FROM cleaned_customer_orders c
JOIN cleaned_runner_orders r
  ON c.order_id = r.order_id
WHERE r.cancellation IS NULL
GROUP BY c.pizza_id;


-- How many Vegetarian and Meatlovers were ordered by each customer?
SELECT 
  c.customer_id,
  SUM(CASE WHEN n.pizza_name = 'Vegetarian' THEN 1 ELSE 0 END) AS vegetarian_pizza,
  SUM(CASE WHEN n.pizza_name = 'Meatlovers' THEN 1 ELSE 0 END) AS meatlovers_pizza
FROM cleaned_customer_orders c
JOIN pizza_names n 
  ON c.pizza_id = n.pizza_id
GROUP BY c.customer_id;


-- What was the maximum number of pizzas delivered in a single order?
select 
	max(no_of_pizza) as max_pizza_single_order
from 
(select
	c.order_id,
	count(c.order_id) as no_of_pizza
from cleaned_customer_orders c
join cleaned_runner_orders r
on c.order_id = r.order_id
where r.cancellation is NULL
group by c.order_id) v;

-- For each customer, how many delivered pizzas had at least 1 change and how many had no changes?
SELECT
  c.customer_id,
  SUM(CASE 
        WHEN (c.exclusions IS NOT NULL OR c.extras IS NOT NULL) THEN 1 
        ELSE 0 
      END) AS with_changes,
  SUM(CASE 
        WHEN (c.exclusions IS NULL AND c.extras IS NULL) THEN 1 
        ELSE 0 
      END) AS no_changes
FROM cleaned_customer_orders c
JOIN cleaned_runner_orders r
  ON c.order_id = r.order_id
WHERE r.cancellation IS NULL
GROUP BY c.customer_id;


-- How many pizzas were delivered that had both exclusions and extras?
select 
	sum(case
			when c.exclusions is not NULL and c.extras is not null then 1
            else 0
		end) as ex_ex
from cleaned_customer_orders c
join cleaned_runner_orders r
on c.order_id = r.order_id
where r.cancellation is NULL;

-- What was the total volume of pizzas ordered for each hour of the day?
select 
	hour(order_time) as hour_of_day,
    count(*)
from cleaned_customer_orders
group by hour_of_day;

-- What was the volume of orders for each day of the week?
select 
	DAYNAME(order_time) as day_name,
    count(distinct order_id) as volume_order
from cleaned_customer_orders
group by day_name;