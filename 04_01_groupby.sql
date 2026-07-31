use mydb;
select * from employees;
select * from departments;
select * from projects;
select * from employee_projects;

-- GROUP BY clause
-- employee per department 
select department_id, count(*) as "No of Employees" from employees group by department_id;
-- department with highest no of employee
select department_id, count(*) as "No of Employees" from employees group by department_id order by count(*) desc limit 1;
-- top 2 department with highest total salary
select department_id, sum(salary) as total_salary from employees group by department_id order by total_salary desc limit 2;
-- avg(salary) of each department
select department_id, avg(salary) from employees group by department_id;

select department_id, sum(salary) as "Total Salary", max(salary) as "Max Salary", min(salary) as "Min Salary", avg(salary) as "Avg Salary" from employees group by department_id order by avg(salary) desc;
-- GROUP BY with Multiple Columns
select department_id, year(hire_date) as "Joining Date", count(*) as "Total employees" from employees group by department_id, year(hire_date) order by year(hire_date) desc;
-- CASE with GROUP BY 
select count(*) as "Total Employees",
    case
        when salary < 55000 then 'Low Salary'
        when salary between 55000 and 65000 then 'Medium Salary'
        else 'High Salary'
    end as salary_class
from employees group by salary_class;