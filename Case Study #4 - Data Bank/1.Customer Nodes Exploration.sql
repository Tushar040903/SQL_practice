-- How many unique nodes are there on the Data Bank system?
select count(distinct node_id) as unique_nodes
from customer_nodes;

-- insight - Data bank current operated with 5 nodes

-- What is the number of nodes per region?
select 
	r.region_name,
    count(distinct n.node_id)
from customer_nodes n
join regions r 
on n.region_id = r.region_id
group by r.region_name;

-- insight - All region has same no of nodes ensuring safety all over 


-- How many customers are allocated to each region?
select
	r.region_name,
    count(distinct n.customer_id) as no_customer
from customer_nodes n
join regions r
on n.region_id = r.region_id
group by r.region_name;

-- insight - Customer distribution across regions appears relatively balanced, helping Data Bank distribute operational load efficiently.



-- How many days on average are customers reallocated to a different node?
select 
    avg(datediff(end_date, start_date)) as avg_reallocation_days
from customer_nodes
where end_date != '9999-12-31';

-- insight -- Frequent reallocations can improve security and reduce hacking risk.
-- However, excessive movement may increase infrastructure and synchronization overhead.


-- What is the median, 80th and 95th percentile for this same reallocation days metric for each region?
with cte as (
    select
        r.region_name,
        datediff(n.end_date, n.start_date) as days_diff,
        
        percent_rank() over(
            partition by r.region_name
            order by datediff(n.end_date, n.start_date)
        ) as pr
    from customer_nodes n
    join regions r
    on n.region_id = r.region_id
    where n.end_date != '9999-12-31'
)

select
    region_name,

    min(case 
        when pr >= 0.50 then days_diff
    end) as median,

    min(case 
        when pr >= 0.80 then days_diff
    end) as percentile_80,

    min(case 
        when pr >= 0.95 then days_diff
    end) as percentile_95

from cte
group by region_name;

