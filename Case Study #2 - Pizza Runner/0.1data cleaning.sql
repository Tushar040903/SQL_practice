USE pizza_runner;

-- CLEANED RUNNER ORDERS
DROP TABLE IF EXISTS cleaned_runner_orders;
CREATE TABLE cleaned_runner_orders AS
SELECT
  order_id,
  runner_id,

  CASE 
    WHEN pickup_time = 'null' OR pickup_time IS NULL THEN NULL
    ELSE CAST(pickup_time AS DATETIME)
  END AS pickup_time,

  CASE 
    WHEN distance = 'null' OR distance IS NULL THEN NULL
    ELSE CAST(REPLACE(REPLACE(distance, 'km', ''), ' ', '') AS DECIMAL(5,2))
  END AS distance,

  CASE 
    WHEN duration = 'null' OR duration IS NULL THEN NULL
    ELSE CAST(REGEXP_REPLACE(duration, '[^0-9]', '') AS UNSIGNED)
  END AS duration,

  CASE 
    WHEN cancellation IN ('null', '') THEN NULL
    ELSE cancellation
  END AS cancellation

FROM runner_orders;


-- CLEANED CUSTOMER ORDERS
DROP TABLE IF EXISTS cleaned_customer_orders;
CREATE TABLE cleaned_customer_orders AS
SELECT DISTINCT
  order_id,
  customer_id,
  pizza_id,

  CASE 
    WHEN exclusions IN ('null', '') THEN NULL
    ELSE exclusions
  END AS exclusions,

  CASE 
    WHEN extras IN ('null', '') THEN NULL
    ELSE extras
  END AS extras,

  order_time

FROM customer_orders;