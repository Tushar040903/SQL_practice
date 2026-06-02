-- Based off the 8 sample customers provided in the sample from the subscriptions table, write a brief description about each customer’s onboarding journey.
-- Try to keep it as short as possible - you may also want to run some sort of join to make your explanations a bit easier!

SELECT
    s.customer_id,
    p.plan_name,
    s.start_date
FROM subscriptions s
JOIN plans p
ON s.plan_id = p.plan_id
ORDER BY s.customer_id, s.start_date;

-- most of the customer firstly started with the trial plan - thus trial plan lets customer
-- to get exprience which in return converted many customers to active users