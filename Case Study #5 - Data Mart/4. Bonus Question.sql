-- Which areas of the business have the highest negative impact in sales metrics performance in 2020 for the 12 week before and after period?

-- region
-- platform
-- age_band
-- demographic
-- customer_type
-- Do you have any further recommendations for Danny’s team at Data Mart or any interesting insights based off this analysis?

select 
	region,
    platform,
    age_band,
    demographic,
    customer_type,
    sum(case
			when week_date between '2020-06-15' and date_add('2020-06-15', interval 12 week)
            then sales
		end) as after_sales,
	SUM(
    CASE
        WHEN week_date BETWEEN 
            DATE_SUB('2020-06-15', INTERVAL 12 WEEK)
            AND '2020-06-15'
        THEN sales
        ELSE 0
    END
) AS before_sales
from weekly_sales
group by region,
    platform,
    age_band,
    demographic,
    customer_type;