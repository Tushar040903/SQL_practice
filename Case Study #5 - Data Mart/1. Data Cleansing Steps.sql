-- In a single query, perform the following operations and generate a new table in the data_mart schema named clean_weekly_sales:

-- Convert the week_date to a DATE format

-- Add a week_number as the second column for each week_date value, for example any value from the 1st of January to 7th of January will be 1, 8th to 14th will be 2 etc

-- Add a month_number with the calendar month for each week_date value as the 3rd column

-- Add a calendar_year column as the 4th column containing either 2018, 2019 or 2020 values

-- Add a new column called age_band after the original segment column using the following mapping on the number inside the segment value

-- segment	age_band
-- 1	Young Adults
-- 2	Middle Aged
-- 3 or 4	Retirees
-- Add a new demographic column using the following mapping for the first letter in the segment values:
-- segment	demographic
-- C	Couples
-- F	Families
-- Ensure all null string values with an "unknown" string value in the original segment column as well as the new age_band and demographic columns

-- Generate a new avg_transaction column as the sales value divided by transactions rounded to 2 decimal places for each record
ALTER TABLE weekly_sales
MODIFY COLUMN week_date VARCHAR(20);
UPDATE weekly_sales
SET week_date = STR_TO_DATE(week_date, '%d/%m/%y');
ALTER TABLE weekly_sales
MODIFY COLUMN week_date DATE;


ALTER TABLE weekly_sales
ADD COLUMN week_number INT;

UPDATE weekly_sales
SET week_number = FLOOR((DAYOFYEAR(week_date) - 1) / 7) + 1;

alter table weekly_sales
Add column month_number int;

update weekly_sales
set month_number = month(week_date);

alter table weekly_sales
Add column calender_year int;

update weekly_sales
set calender_year = year(week_date);

ALTER TABLE weekly_sales
ADD COLUMN age_band VARCHAR(20);

UPDATE weekly_sales
SET age_band = 
CASE
    WHEN RIGHT(segment,1) = '1' THEN 'Young Adults'
    WHEN RIGHT(segment,1) = '2' THEN 'Middle Aged'
    WHEN RIGHT(segment,1) IN ('3','4') THEN 'Retirees'
END;

ALTER TABLE weekly_sales
ADD COLUMN demographic VARCHAR(20);

UPDATE weekly_sales
SET demographic = 
CASE
    WHEN Left(segment,1) = 'C' THEN 'Couples'
    WHEN left(segment,1) = 'F' THEN 'Families'
    
END;


UPDATE weekly_sales
SET age_band = 'unknown'
WHERE age_band IS NULL;

UPDATE weekly_sales
SET demographic = 'unknown'
WHERE demographic IS NULL;

UPDATE weekly_sales
SET segment = 'unknown'
WHERE segment IS NULL;

alter table weekly_sales
add column avg_transaction float;

update weekly_sales
set avg_transaction = round((sales *1.0 / transactions), 2);
