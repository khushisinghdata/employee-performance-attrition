create database employee_performance_db;
use employee_performance_db;

-- Check the structure of the employee_records table
describe employee_records;

-- Display the first 10 records from the employee_records table
select * from employee_records
limit 10;

select * from employee_records
where Employee_Name is null or Salary is null or Performance_Rating is null;

-- Find duplicate employee IDs
select Employee_ID,count(*) as Count
from employee_records
group by Employee_ID
having count(*)>1;


alter table `employee_records`
rename column `Performance Rating` to `Performance_Rating`;

-- 1.Count total Employees
select count(*) as Total_Employees
from employee_records;

-- 2.Count How many left
select count(*) as Total_Attrition
from employee_records
where Attrition = "Yes";

-- 3.Total number of employees who left per department
select Department,
count(*) as total_employees,
sum(Attrition = "Yes")as total_left
from employee_records
group by Department
order by total_left desc;

-- 4.Male vs female attrition count
select Gender,
count(*) as total_left
from employee_records
where Attrition = "Yes"
group by Gender
order by total_left desc;

-- 5.Promotion vs Attrition Count
select Promotion_Last_3_Years,
count(*) as total_employees,
sum(Attrition = "Yes") as total_left
from employee_records
group by Promotion_Last_3_Years
order by total_left desc;

-- 6.Top 10 Performers
select Employee_ID,Employee_Name,Department,Performance_Rating
from employee_records
order by Performance_Rating desc
limit 10;

-- 7.Top performing department based on average performance rating
select Department,
avg(Performance_Rating)as avg_performance
from employee_records
group by Department
order by avg_performance desc
limit 1;

-- 8.Number of employee and number of exits by work life balance 3 score
select Work_Life_Balance_Score,
count(*) as Total_Employees,
sum(Attrition = "Yes") as Total_Attrition
from employee_records
group by Work_Life_Balance_Score
order by Work_Life_Balance_Score;

-- 9.Is there a risk of attrition for employees with job satisfaction below 3
select sum(Job_Satisfaction_Score<3)as low_satisfaction_count,
sum(Attrition = "Yes") as total_attrition_among_low_satisfaction
from employee_records;

-- 10.Top 3 job roles by Average Salary
select Job_Role,round(AVG(Salary),2) as Avg_Salary
from employee_records
group by Job_Role
order by Avg_Salary desc
limit 3;

-- 11.High Investment,low return(Training vs Performance vs Salary)
select Employee_Name,Department,Salary,Training_Hours,Performance_Rating
from employee_records
where Salary>(select avg(Salary)from employee_records)
and Training_Hours>40
and Performance_Rating<=2
order by salary desc,
Training_Hours desc;

