Create Table hr_employees (age int,
attrition varchar(5),
business_travel Varchar(50),
department varchar(50),
distance_from_home int,
education int,
education_field varchar(50),
employee_number Int primary key,
environment_satisfaction int,
gender varchar(10),
job_involvement Int,
job_level int,
job_role Varchar(50),
job_satisfaction int,
marital_status varchar(20),
monthly_income int,
num_companies_worked int,
over_time varchar(5),
percent_salary_hike int, 
performance_rating int, 
relationship_satisfaction int,
stock_option_level int,
total_working_years int,
traning_times_last_year int,
work_life_balance int,
years_at_company int,
years_in_current_role int,
years_since_last_promotion int,
years_with_curr_manager int);

Select Count(*) from hr_employees Limit 10;

Select Count(employee_number) as total_employees,
Count(Case when attrition = 'Yes' then 1 End) as employees_left,
Count(Case when attrition = 'No' then 1 End) as active_employees,
Round(Count(Case when attrition = 'Yes' then 1 End)*100.0 / Count(employee_number),2)
as attrition_rate_pct
From hr_employees; 

Select department, Count(employee_number) as total_employees, 
Count(Case when attrition = 'Yes' then 1 End) as employees_left,
Round(Count(Case when attrition = 'Yes' then 1 End)*100.0 / Count(employee_number),2)
as attrition_rate_pct
From hr_employees
Group by department
Order by attrition_rate_pct desc;

Select over_time, Count(*) as total_employees, 
Sum(Case when attrition = 'Yes' Then 1 Else 0 End) as employees_left,
Round(Sum(Case when attrition = 'Yes' Then 1 Else 0 End * 100.0) / Count(*),2) as 
attrition_rate_pct
From hr_employees
Group by over_time
Order by attrition_rate_pct DESC; 

Select department, attrition, Count(*) as employee_count,
Round(Avg(monthly_income),0) as avg_monthly_income,
min(monthly_income) as min_monthly_income,
max(monthly_income) as max_monthly_income
From hr_employees 
Group by department, attrition
Order by department asc, attrition desc;

Select job_role, department, Count(*) as total_employees, 
Sum(Case when attrition = 'Yes' then 1 else 0 End) as employees_left, 
Round(Sum(Case when attrition = 'Yes' then 1 else 0 End) * 100.0 / Count(*),2) as attrition_rate_pct,
Round(Avg(monthly_income),0) as avg_monthly_income
From hr_employees
Group by job_role, department
Order by attrition_rate_pct desc; 