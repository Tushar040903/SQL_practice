select * from sql_cx_live.users t1
cross join sql_cx_live.groups ts;

-- INNER join
select * from sql_cx_live.membership as t1
inner join sql_cx_live.users t2
on t1.user_id = t2.user_id;

-- LEFT JOIN
select * from sql_cx_live.membership as t1
left join sql_cx_live.users t2
on t1.user_id = t2.user_id;

-- RIGHT JOIN
select * from sql_cx_live.membership as t1
right join sql_cx_live.users t2
on t1.user_id = t2.user_id;

-- OUTER JOIN note - we cannot do outer join directly in mysql
select * from sql_cx_live.membership as t1
outer join sql_cx_live.users t2
on t1.user_id = t2.user_id;

-- UNION - not include duplicates
select * from sql_cx_live.person1
union 
select * from sql_cx_live.person2;

-- UNION ALL - include duplicates
select * from sql_cx_live.person1
union all
select * from sql_cx_live.person2;

-- INTERSECT
-- UNION - not include duplicates
select * from sql_cx_live.person1
intersect 
select * from sql_cx_live.person2;

-- EXCEPT
select * from sql_cx_live.person1
except 
select * from sql_cx_live.person2;

-- OUTER JOIN - left join union right join
select * from sql_cx_live.membership t1
left join sql_cx_live.users t2
on t1.user_id = t2.user_id
union 
select * from sql_cx_live.membership t1
right join sql_cx_live.users t2
on t1.user_id = t2.user_id;

-- SELF JOIN
select * from sql_cx_live.users t1
join sql_cx_live.users t2
on t1.emergency_contact = t2.user_id;

-- joining tables with more than one column
select * from sql_cx_live.students t1
join sql_cx_live.class t2
on t1.class_id = t2.class_id 
and t1.enrollment_year = t2.class_year;

-- joining more than two tables











