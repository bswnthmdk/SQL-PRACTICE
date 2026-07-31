use mydb;
select * from employees;
select * from departments;
select * from projects;
select * from employee_projects;

select * from employees e right join departments d on e.department_id = d.department_id;

-- department name and the number of employees, including departments that have no employees (5, legal)
select d.department_id, d.department_name, count(*) as "No of Employees" from employees e right join departments d on e.department_id = d.department_id group by d.department_id; 
-- WRONG! due to the 'count(*)' which counts the no of rows (including the rows of 'null') gives 'legal' department's "No of Employees" -> 1
select d.department_id, d.department_name, count(e.employee_id) as "No of Employees" from employees e right join departments d on e.department_id = d.department_id group by d.department_id; -- CORRECT!