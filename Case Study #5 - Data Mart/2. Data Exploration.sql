-- What day of the week is used for each week_date value?
SELECT DISTINCT
    DAYNAME(week_date) AS day_name
FROM weekly_sales;



-- What range of week numbers are missing from the dataset?


-- How many total transactions were there for each year in the dataset?
SELECT 
    calender_year,
    SUM(transactions) AS total_transactions
FROM weekly_sales
GROUP BY calender_year;



-- What is the total sales for each region for each month?
select 
	region,
    calender_year,
    month_number,
    sum(sales)
from weekly_sales
group by region, calender_year, month_number;


-- What is the total count of transactions for each platform
select 
	platform,
    sum(transactions)
from weekly_sales
group by platform;

-- insight - both platform have similar number of transaction showing uniform distr
-- ibution of bussiness across platforms


-- What is the percentage of sales for Retail vs Shopify for each month?
SELECT 
    calender_year,
    month_number,
    ROUND(
        100 * SUM(CASE WHEN platform = 'Retail' THEN sales END) 
        / SUM(sales),
        2
    ) AS retail_percentage,
    
    ROUND(
        100 * SUM(CASE WHEN platform = 'Shopify' THEN sales END) 
        / SUM(sales),
        2
    ) AS shopify_percentage

FROM weekly_sales
GROUP BY calender_year, month_number
ORDER BY calender_year, month_number;



-- What is the percentage of sales by demographic for each year in the dataset?
SELECT 
    calender_year,

    ROUND(
        100 * SUM(CASE WHEN demographic = 'Couples' THEN sales ELSE 0 END)
        / SUM(sales),
        2
    ) AS couples_percentage,

    ROUND(
        100 * SUM(CASE WHEN demographic = 'Families' THEN sales ELSE 0 END)
        / SUM(sales),
        2
    ) AS family_percentage,

    ROUND(
        100 * SUM(CASE WHEN demographic = 'unknown' THEN sales ELSE 0 END)
        / SUM(sales),
        2
    ) AS unknown_percentage

FROM weekly_sales
GROUP BY calender_year;

    




-- Which age_band and demographic values contribute the most to Retail sales?
select
	age_band,
    demographic,
    sum(case
			when platform = 'Retail' then sales else 0
		end) as retail_sales
from weekly_sales
group by age_band, demographic
order by retail_sales desc;


-- Can we use the avg_transaction column to find the average transaction size for each year for Retail vs Shopify? If not - how would you calculate it instead?
SELECT
    calender_year,
    platform,
    ROUND(SUM(sales) * 1.0 / SUM(transactions), 2) AS avg_transaction_size
FROM weekly_sales
GROUP BY calender_year, platform
ORDER BY calender_year, platform;

