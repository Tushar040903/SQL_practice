-- To test out a few different hypotheses - the Data Bank team wants to run an experiment where different groups of customers would be allocated data using 3 different options:

-- Option 1: data is allocated based off the amount of money at the end of the previous month
-- Option 2: data is allocated on the average amount of money kept in the account in the previous 30 days
-- Option 3: data is updated real-time
-- For this multi-part challenge question - you have been requested to generate the following data elements to help the Data Bank team estimate how much data will need to be provisioned for each option:

-- running customer balance column that includes the impact each transaction
-- customer balance at the end of each month
-- minimum, average and maximum values of the running balance for each customer
-- Using all of the data available - how much data would have been required for each option on a monthly basis?

-- Part 1 : Running customer balance

with running_balance_cte as (
    select
        customer_id,
        txn_date,
        txn_type,
        
        case
            when txn_type = 'deposit' then txn_amount
            else -txn_amount
        end as transaction_value,

        sum(
            case
                when txn_type = 'deposit' then txn_amount
                else -txn_amount
            end
        ) over(
            partition by customer_id
            order by txn_date
        ) as running_balance

    from customer_transactions
)

select *
from running_balance_cte;

-- Part 2 : Customer balance at end of each month

with monthly_balance as (
    select
        customer_id,
        month(txn_date) as mon,

        sum(
            case
                when txn_type = 'deposit' then txn_amount
                else -txn_amount
            end
        ) as net_change
    from customer_transactions
    group by customer_id, mon
)

select
    customer_id,
    mon,

    sum(net_change) over(
        partition by customer_id
        order by mon
    ) as closing_balance
from monthly_balance;

-- Part 3 : Minimum, Average and Maximum running balance

with running_balance as (
    select
        customer_id,
        txn_date,

        sum(
            case
                when txn_type = 'deposit' then txn_amount
                else -txn_amount
            end
        ) over(
            partition by customer_id
            order by txn_date
        ) as running_balance

    from customer_transactions
)

select
    customer_id,
    min(running_balance) as min_balance,
    avg(running_balance) as avg_balance,
    max(running_balance) as max_balance
from running_balance
group by customer_id;

-- Option 1 :
-- Allocation based on previous month closing balance

with monthly_balance as (
    select
        customer_id,
        month(txn_date) as mon,

        sum(
            case
                when txn_type = 'deposit' then txn_amount
                else -txn_amount
            end
        ) as net_change
    from customer_transactions
    group by customer_id, mon
),

closing_balance as (
    select
        customer_id,
        mon,

        sum(net_change) over(
            partition by customer_id
            order by mon
        ) as closing_balance
    from monthly_balance
)

select
    mon,
    sum(
        lag(closing_balance) over(
            partition by customer_id
            order by mon
        )
    ) as required_data
from closing_balance
group by mon;

-- Option 2 :
-- Allocation based on average balance of previous 30 days

with running_balance as (
    select
        customer_id,
        txn_date,

        sum(
            case
                when txn_type = 'deposit' then txn_amount
                else -txn_amount
            end
        ) over(
            partition by customer_id
            order by txn_date
        ) as running_balance
    from customer_transactions
)

select
    month(txn_date) as mon,
    avg(running_balance) as required_data
from running_balance
group by mon;


-- Option 3 :
-- Real time allocation

with running_balance as (
    select
        customer_id,
        txn_date,

        sum(
            case
                when txn_type = 'deposit' then txn_amount
                else -txn_amount
            end
        ) over(
            partition by customer_id
            order by txn_date
        ) as running_balance
    from customer_transactions
)

select
    month(txn_date) as mon,
    max(running_balance) as required_data
from running_balance
group by mon;