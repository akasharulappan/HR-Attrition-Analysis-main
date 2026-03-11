-- create database HR_Analytics;

-- use hr_analytics;

-- select count(*)from hr_attrition_analysis;

-- select count(*)from hr_attrition_analysis where attrition is null;

-- select count(distinct employee_id)from hr_attrition_analysis;

-- show tables; 

-- describe table hr_attrition_analysis;

-- describe hr_attrition_analysis;

-- =========================================================ATTRITION OVERVIEW=========================================================== 

-- select ATTRITION,count(*)as EMPLOYEECOUNT from hr_attrition_analysis group by attrition;

-- =========================================================ATTRITION RATE=========================================================== 
-- -----simple way:
-- select round(sum(attrition_count)*100 /sum(employeecount),2) as attrition_rate from hr_attrition_analysis;

-- -----toughest way:
-- SELECT 
-- ROUND(
-- (SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2
-- ) AS attrition_rate_percentage
-- FROM hr_attrition_analysis;

-- =========================================================ATTRITION BY DEPARTMENT=========================================================== 

-- select department, count(*) as attrition_count
--    from hr_attrition_analysis
--    where attrition = 'yes'
--    group by department
--    order by attrition_count;

--                                                      OR

-- select department,attrition, count(*) as attrition_count
-- from hr_attrition_analysis
-- group by department,attrition
-- order by attrition_count desc;

-- =========================================================ATTRITION BY JOBROLE=========================================================== 

-- select jobrole, count(*) as attrition_count
-- from hr_attrition_analysis
-- where attrition = 'yes'
-- group by jobrole
-- order by attrition_count desc;

-- =========================================================ATTRITION BY OVERTIME=========================================================== 

-- select overtime, count(*) as attrition_count
-- from hr_attrition_analysis
-- where attrition = "yes"
-- group by overtime
-- order by attrition_count;

-- =========================================================ATTRITION BY INCOME=========================================================== 

-- select
-- case when monthly_income < 3000 then 'Low income'
-- when monthly_income between 3000 and 7000 then 'Mid income'
-- else 'high income'
-- end as income_group,
-- count(*)as attrition_count
-- from hr_attrition_analysis
-- where attrition = 'yes'
-- group by income_group
-- order by attrition_count;

-- =========================================================ATTRITION BY AGEGROUP=========================================================== 

-- select age , count(*) as attrition_count
-- from hr_attrition_analysis
-- where attrition = "yes"
-- group by age
-- order by attrition_count;

-- --------------------------------------------or-----------------------------------------

-- SELECT
-- CASE
-- WHEN Age < 25 THEN 'Under 25'
-- WHEN Age BETWEEN 25 AND 34 THEN '25–34'
-- WHEN Age BETWEEN 35 AND 44 THEN '35–44'
-- WHEN Age BETWEEN 45 AND 54 THEN '45–54'
-- ELSE '55+'
-- END AS age_group,
-- COUNT(*) AS attrition_count
-- FROM hr_attrition_analysis
-- WHERE Attrition = 'Yes'
-- GROUP BY age_group
-- ORDER BY attrition_count DESC;
