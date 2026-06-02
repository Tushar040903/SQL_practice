-- What is the unique count and total amount for each transaction type?
select 
	txn_type,
    count(*) as unique_count,
    sum(txn_amount) as total_amount
from customer_transactions
group by txn_type;

-- insight - Deposits contribute the highest transaction amount, indicating strong customer trust and liquidity within Data Bank.
-- Higher deposits provide the bank with more capital for lending, investments, and operational stability.
-- Additional stronger insight:
-- Comparing deposits against withdrawals and purchases can help evaluate whether customer balances are generally growing or shrinking over time.



-- What is the average total historical deposit counts and amounts for all customers?
with cte as (
select 
	customer_id,
    count(txn_type) as count_txn,
    sum(txn_amount) as amount
from customer_transactions
where txn_type = 'deposit'
group by customer_id
)

select 
	avg(count_txn),
    avg(amount)
from cte;

-- insight -- 
-- Higher average deposit frequency indicates stronger customer engagement.
-- Higher average deposit amount suggests customers maintain larger balances, increasing liquidity for the bank.


-- For each month - how many Data Bank customers make more than 1 deposit and either 1 purchase or 1 withdrawal in a single month?
with temp as (select 
	customer_id,
    month(txn_date) as mon,
    sum(case
			when txn_type = 'deposit' then 1 else 0
		end) as deposits,
	sum(case
			when txn_type = 'purchase' then 1 else 0
		end) as purchases,
	sum(case
			when txn_type = 'withdrawal' then 1 else 0
		end) as withdrawals
from customer_transactions
group by customer_id, mon)

select 
	mon ,
	count(*)
from temp 
where deposits > 1 and (purchases >= 1 or withdrawals >= 1)
group by mon;

-- insight - Customers in Month 4 showed lower combined transactional engagement. 


-- What is the closing balance for each customer at the end of the month?
with monthly_txn as (
    select
        customer_id,
        month(txn_date) as mon,
        
        sum(case
                when txn_type = 'deposit' then txn_amount
                else -txn_amount
            end) as net_change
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
from monthly_txn;



-- What is the percentage of customers who increase their closing balance by more than 5%?