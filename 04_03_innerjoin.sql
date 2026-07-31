use mydb;
select * from employees;
select * from departments;
select * from projects;
select * from employee_projects;

select * from employees e inner join departments d on e.department_id = d.department_id;

-- each employee's name and department name
select e.employee_id, concat(e.first_name, ' ', e.last_name) as "Full Name", d.department_name from employees e inner join departments d on e.department_id = d.department_id;
-- department names that have at least one employee
select distinct d.department_name from employees e inner join departments d on e.department_id = d.department_id;
select d.department_name from employees e inner join departments d on e.department_id = d.department_id group by e.department_id;
-- department name and the number of employees in each department
select d.department_name, count(*) as "No of Employees" from employees e inner join departments d on e.department_id = d.department_id group by e.department_id, d.department_name;
-- department name and the highest salary in each department
select d.department_name, max(e.salary) as "Max Salary" from employees e inner join departments d on e.department_id = d.department_id group by e.department_id, d.department_name;
-- department name and the average salary of employees in each department
select d.department_name, avg(e.salary) as "Avg Salary" from employees e inner join departments d on e.department_id = d.department_id group by e.department_id, d.department_name;
-- employee name and department name of employees whose salary is greater than 60000
select concat(e.first_name, ' ', e.last_name) as "Full Name", d.department_name, e.salary from employees e inner join departments d on e.department_id = d.department_id where e.salary > 60000;
-- department name and the number of employees, but show only those departments having more than one employee
select d.department_name, count(*) as "No of Employees" from employees e inner join departments d on e.department_id = d.department_id group by e.department_id, d.department_name having count(*) > 1;
-- department name and the total salary of employees in each department, but show only those departments whose total salary is greater than 100000
select d.department_name, sum(e.salary) as "Total Salary of Employees" from employees e inner join departments d on e.department_id = d.department_id group by e.department_id, d.department_name having sum(e.salary) > 100000;
-- employee name and salary of employees who earn more than the average salary of their department
select concat(e1.first_name, ' ', e1.last_name) as "Full Name", e1.salary from employees e1 inner join departments d on e1.department_id = d.department_id where e1.salary > (select avg(e2.salary) from employees e2 where e2.department_id = e1.department_id);
-- department name and the highest-paid employee's name in each department
select d.department_name, concat(e1.first_name, ' ', e1.last_name) as "Full Name", e1.salary from employees e1 inner join departments d on e1.department_id = d.department_id where e1.salary = (select max(e2.salary) from employees e2 where e2.department_id = e1.department_id);
-- employee name, department name, and department average salary for every employee
select  concat(e1.first_name, ' ', e1.last_name) as "Full Name", d.department_name, (select avg(e2.salary) from employees e2 where e2.department_id = e1.department_id) as "Dept Avg Salary" from employees e1 inner join departments d on e1.department_id = d.department_id;
