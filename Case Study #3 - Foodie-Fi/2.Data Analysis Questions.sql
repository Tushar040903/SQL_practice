-- How many customers has Foodie-Fi ever had?
select count(distinct customer_id) as total_customers
from subscriptions;

-- insight - Foodie-Fi acquired 1000 unique customers, showing strong early user adoption in its early year.



-- What is the monthly distribution of trial plan start_date values for our dataset - use the start of the month as the group by value
SELECT 
    DATE_FORMAT(start_date, '%Y-%m-01') AS month_start,
    COUNT(*) AS trial_count
FROM subscriptions s
JOIN plans p
ON s.plan_id = p.plan_id
WHERE p.plan_name = 'trial'
GROUP BY month_start
ORDER BY month_start;

-- insight - Trial subscriptions were consistently distributed across months, indicating steady customer acquisition throughout the year.


-- What plan start_date values occur after the year 2020 for our dataset? Show the breakdown by count of events for each plan_name
select
    p.plan_name,
    count(*)
from subscriptions s
join plans p
on s.plan_id = p.plan_id
where s.start_date > '2020-12-31'
group by p.plan_name;

-- insight - A significant number of churn events occurred after 2020, suggesting the need for deeper customer retention analysis.


-- What is the customer count and percentage of customers who have churned rounded to 1 decimal place?
select count(distinct s.customer_id)
from subscriptions s
join plans p
on s.plan_id = s.plan_id
where p.plan_name = 'churn'



-- How many customers have churned straight after their initial free trial - what percentage is this rounded to the nearest whole number?




-- What is the number and percentage of customer plans after their initial free trial?





-- What is the customer count and percentage breakdown of all 5 plan_name values at 2020-12-31?
-- How many customers have upgraded to an annual plan in 2020?
-- How many days on average does it take for a customer to an annual plan from the day they join Foodie-Fi?
-- Can you further breakdown this average value into 30 day periods (i.e. 0-30 days, 31-60 days etc)
-- How many customers downgraded from a pro monthly to a basic monthly plan in 2020?