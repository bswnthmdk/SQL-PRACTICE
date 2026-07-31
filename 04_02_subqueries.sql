use mydb;
select * from employees;
select * from departments;
select * from projects;
select * from employee_projects;

-- employees with highest salary
select employee_id, concat(first_name, ' ', last_name) as "Full Name", salary from employees where salary >= (select max(salary) from employees);
-- employees with 2nd highest salary
select employee_id, concat(first_name, ' ', last_name) as "Full Name", salary from employees where salary = (select distinct salary from employees order by salary desc limit 1 offset 1);
-- employees with > avg(salary)
select employee_id, concat(first_name, ' ', last_name) as "Full Name", salary from employees where salary > (select avg(salary) from employees);
-- department(s) whose average salary is greater than the overall average salary
select department_id, avg(salary) from employees group by department_id having avg(salary) > (select avg(salary) from employees);
-- employee(s) whose salary is equal to the average salary of their department
select department_id, concat(first_name, ' ', last_name) as "Full Name", salary from employees e1 where salary = ( select avg(salary) from employees e2 where e2.department_id = e1.department_id);
-- employee(s) whose salary is greater than the average salary of their own department
select department_id, concat(first_name, ' ', last_name) as "Full Name", salary from employees e1 where salary > ( select avg(salary) from employees e2 where e2.department_id = e1.department_id);
-- department(s) that have at least one employee earning more than 50000
select distinct department_id, salary from employees where salary > 50000; -- WRONG! DISTINCT applies to the entire row, not just the department (1, 55000); (1, 72000) pairs are unique
select distinct department_id from employees where salary > 50000; -- CORRECT!
select department_id from employees where salary > 50000 group by department_id; -- after filtering using WHERE, each department appears only once due to GROUP BY.
select distinct department_id from employees e1 where exists( select * from employees e2 where e2.department_id = e1.department_id and e2.salary > 50000);
-- employee(s) who work in the same department as 'Rahul Sharma' (excluding 'Rahul Sharma')
select department_id, concat(first_name, ' ', last_name) as "Full Name" from employees where department_id = (select department_id from employees where first_name = "Rahul" and last_name = "Sharma") and first_name != "Rahul" and last_name <> "Sharma";