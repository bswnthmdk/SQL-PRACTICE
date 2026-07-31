use mydb;
select * from employees;
select * from departments;
select * from projects;
select * from employee_projects;

select * from employees e left join departments d on e.department_id = d.department_id; -- LEFT JOIN
select * from employees e right join departments d on e.department_id = d.department_id; -- RIGHT JOIN

-- department name and the number of employees, including departments that have no employees (5, legal)
select d.department_id, d.department_name, count(*) as "No of Employees" from employees e right join departments d on e.department_id = d.department_id group by d.department_id; 
-- WRONG! due to the 'count(*)' which counts the no of rows (including the rows of 'NULL') gives 'legal' department's "No of Employees" -> 1
select d.department_id, d.department_name, count(e.employee_id) as "No of Employees" from employees e right join departments d on e.department_id = d.department_id group by d.department_id; -- CORRECT! counts only non-NULL employee_id
-- all employees along with their department names, including employees who are not assigned to any department
select e.employee_id, concat(e.first_name, ' ', e.last_name) as "Full Name", d.department_name from employees e left join departments d on e.department_id = d.department_id;
-- all departments along with the employees in each department, including departments that have no employees
select d.department_id, d.department_name, concat(e.first_name, ' ', e.last_name) as "Full Name" from employees e right join departments d on e.department_id = d.department_id;
-- names of employees who do not belong to any department
select concat(e.first_name, ' ', e.last_name) as "Full Name", d.department_name from employees e left join departments d on e.department_id = d.department_id where d.department_id is null;
-- employee name and department name for employees who belong to the 'human resources' department
select concat(e.first_name, ' ', e.last_name) as "Full Name", d.department_name from employees e left join departments d on e.department_id = d.department_id where d.department_name = "human resources";
