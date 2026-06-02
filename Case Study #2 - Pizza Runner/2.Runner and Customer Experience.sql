-- How many runners signed up for each 1 week period? (i.e. week starts 2021-01-01)
select 
	FLOOR(DATEDIFF(registration_date, '2021-01-01') / 7) + 1 AS week_no,
    count(runner_id)
from runners
group by week_no;

-- insight - Week 1 had highest signups → strong initial onboarding


-- What was the average time in minutes it took for each runner to arrive at the Pizza Runner HQ to pickup the order?
SELECT 
  r.runner_id,
  AVG(TIMESTAMPDIFF(MINUTE, c.order_time, r.pickup_time)) AS avg_time
FROM cleaned_customer_orders c 
JOIN cleaned_runner_orders r 
  ON c.order_id = r.order_id
WHERE r.cancellation IS NULL
GROUP BY r.runner_id;

-- insight - runner 3 fastest - efficient pickup


-- Is there any relationship between the number of pizzas and how long the order takes to prepare?
SELECT 
  c.order_id,
  COUNT(*) AS pizza_count,
  TIMESTAMPDIFF(MINUTE, MIN(c.order_time), MIN(r.pickup_time)) AS prep_time
FROM cleaned_customer_orders c
JOIN cleaned_runner_orders r 
  ON c.order_id = r.order_id
WHERE r.cancellation IS NULL
GROUP BY c.order_id;

-- insight - Higher pizza count slightly increases prep time, but not strictly linear


-- What was the average distance travelled for each customer?
SELECT
  c.customer_id,
  AVG(r.distance) AS avg_dist
FROM (
  SELECT DISTINCT order_id, customer_id
  FROM cleaned_customer_orders
) c
JOIN cleaned_runner_orders r 
  ON c.order_id = r.order_id
WHERE r.cancellation IS NULL
GROUP BY c.customer_id;

-- insight - Customers farther away (~20km+) may face longer delivery distances → potential service optimization needed



-- What was the difference between the longest and shortest delivery times for all orders?
SELECT 
  MAX(duration) - MIN(duration) AS diff_delivery_time
FROM cleaned_runner_orders
WHERE cancellation IS NULL;

-- insight - high variability in delivery time -> inconsistent delivery performance


-- What was the average speed for each runner for each delivery and do you notice any trend for these values?
SELECT 
  r.order_id,
  r.runner_id,
  ROUND((r.distance / r.duration) * 60, 2) AS speed_kmh,
  ROUND(temp.avg_speed, 2) AS avg_speed_kmh,
  ROUND((r.distance / r.duration) * 60 - temp.avg_speed, 2) AS diff_from_avg
FROM cleaned_runner_orders r
JOIN (
  SELECT 
    runner_id,
    (SUM(distance) / SUM(duration)) * 60 AS avg_speed
  FROM cleaned_runner_orders 
  WHERE cancellation IS NULL
  GROUP BY runner_id
) temp
ON r.runner_id = temp.runner_id
WHERE r.cancellation IS NULL;

-- insight - Some deliveries are below runner’s average speed → possible delays (traffic, order size, inefficiency)


-- What is the successful delivery percentage for each runner?
select 
	runner_id,
    (sum(case
			when cancellation is NULL then 1 
            else 0
		end))/(count(*))*100 as succesful_delivery_pert
from cleaned_runner_orders
group by runner_id;

-- insight -  Runner 1 is most reliable (100%), runner 3 needs improvement (low success rate)        
        
        
        