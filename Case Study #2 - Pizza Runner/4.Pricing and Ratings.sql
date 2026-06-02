-- If a Meat Lovers pizza costs $12 and Vegetarian costs $10 and there were no charges for changes - how much money has Pizza Runner made so far if there are no delivery fees?
SELECT 
  SUM(
    CASE 
      WHEN c.pizza_id = 1 THEN 12
      WHEN c.pizza_id = 2 THEN 10
    END
  ) AS total_revenue
FROM cleaned_customer_orders c
JOIN cleaned_runner_orders r
  ON c.order_id = r.order_id
WHERE r.cancellation IS NULL;

-- insight - Meat Lovers contributes more revenue due to both higher price and higher order volume.

-- What if there was an additional $1 charge for any pizza extras?
	-- Add cheese is $1 extra
    

    
-- The Pizza Runner team now wants to add an additional ratings system that allows customers to rate their runner, how would you design an additional table for this new dataset - generate a schema for this new table and insert your own data for ratings for each successful customer order between 1 to 5.
CREATE TABLE runner_rating (
    order_id INT PRIMARY KEY,
    customer_id INT,
    runner_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    extra_remark VARCHAR(150)
);

INSERT INTO runner_rating 
(order_id, customer_id, runner_id, rating, extra_remark)
VALUES
(1, 101, 1, 5, 'Fast delivery and hot pizza'),
(2, 101, 1, 4, 'Good service'),
(3, 102, 1, 5, 'Very quick delivery'),
(4, 103, 2, 3, 'Slightly delayed delivery'),
(5, 104, 3, 4, 'Good overall experience'),
(7, 105, 2, 2, 'Pizza arrived cold'),
(8, 102, 2, 5, 'Excellent delivery'),
(10, 104, 1, 4, 'Delivery was smooth');



-- Using your newly generated table - can you join all of the information together to form a table which has the following information for successful deliveries?
-- customer_id
-- order_id
-- runner_id
-- rating
-- order_time
-- pickup_time
-- Time between order and pickup
-- Delivery duration
-- Average speed
-- Total number of pizzas

SELECT 
    rr.customer_id,
    c.order_id,
    r.runner_id,
    rr.rating,
    MIN(c.order_time) AS order_time,
    r.pickup_time,
    
    TIMESTAMPDIFF(
        MINUTE,
        MIN(c.order_time),
        r.pickup_time
    ) AS time_to_pickup,

    r.duration AS delivery_duration,

    ROUND((r.distance / r.duration) * 60, 2) AS avg_speed_kmh,

    COUNT(c.pizza_id) AS total_pizzas

FROM cleaned_customer_orders c 
JOIN cleaned_runner_orders r
    ON c.order_id = r.order_id

JOIN runner_rating rr
    ON c.order_id = rr.order_id

WHERE r.cancellation IS NULL

GROUP BY 
    rr.customer_id,
    c.order_id,
    r.runner_id,
    rr.rating,
    r.pickup_time,
    r.duration,
    r.distance;
    
    

-- If a Meat Lovers pizza was $12 and Vegetarian $10 fixed prices with no cost for extras and each runner is paid $0.30 per kilometre traveled - how much money does Pizza Runner have left over after these deliveries?

SELECT 
  SUM(
    CASE 
      WHEN c.pizza_id = 1 THEN 12
      WHEN c.pizza_id = 2 THEN 10
    END
  ) - sum(r.distance*0.3) as total_revenue
  
FROM cleaned_customer_orders c
JOIN cleaned_runner_orders r
  ON c.order_id = r.order_id
WHERE r.cancellation IS NULL;







 