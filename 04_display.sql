use mydb;
select * from employees;
select * from departments;
select * from projects;
select * from employee_projects;

select first_name as 'First Name', last_name as 'Last Name' from employees where employment_status = 'active';
select * from employees order by salary desc limit 1;
select distinct department_id from employees;
select round(salary/1000, 2) as 'After XX' from employees where salary > 60000;
select concat(first_name, ' ', last_name) as 'Full Name' from employees;
select * from employees where salary > (select avg(salary) from employees);

-- WHERE clause
select * from employees where department_id = 1 and salary > 50000;
select * from employees where department_id = 1 or  department_id = 2;
select * from employees where (department_id = 1 or  department_id = 2) and salary > 50000;
select * from employees where salary != 55000;

-- finiding null
select * from employees where salary = null; -- It doesn't work
select * from employees where salary is not null;

-- matching pattern
select email from employees where email like '%@example.com%'; -- conatins (case insensitive)
select email from employees where email not like '%@exhle.com%'; -- doesn't contain (case insensitive)
select email from employees where email like '%@example.com'; -- ending with
select contact_number from employees where contact_number like '98%'; -- starting with
select first_name from employees where first_name like binary 'Rahul'; -- for case sensitive search
select * from employees where salary between 50000 and 100000; -- end values includes
select * from employees where department_id in (1, 2); -- lists that satisfies the list(case insensitive search)

-- using 'LIMIT' , 'OFFSET', 'DISTINCT' etc
select * from employees order by salary desc;
select * from employees order by salary desc limit 5;
select * from employees order by salary desc limit 5 offset 4;
select distinct salary from employees order by salary desc limit 1 offset 1;

-- using 'CASE' to classify employees based on salary range
select employee_id, first_name, last_name, salary,
    case
        when salary < 55000 then 'Low Salary'
        when salary between 55000 and 65000 then 'Medium Salary'
        else 'High Salary'
    end as salary_class
from employees;

-- JOIN
select * from employees join departments on employees.department_id = departments.department_id;
-- Total employees and their respective department_name
select count(*) as "Total employees", departments.department_name from employees join departments on employees.department_id = departments.department_id group by departments.department_id;
-- Employee name and their respective projects
select employees.first_name, employees.last_name, projects.project_name from employee_projects 
join employees on employee_projects.employee_id = employees.employee_id
join projects on employee_projects.project_id = projects.project_id;

-- LEFT JOIN
select concat(e.first_name, " ", e.last_name) as "Full Name", p.project_name from employees e 
left join employee_projects ep on e.employee_id = ep.employee_id
left join projects p on ep.project_id = p.project_id;
-- Total number of employees assigned to each project.
select p.project_name, count(ep.employee_id) as total_employees from projects p
left join employee_projects ep on p.project_id = ep.project_id
group by p.project_id, p.project_name;
-- Total number of projects assigned to each employee.
select concat(e.first_name, ' ', e.last_name) as "Full Name", count(ep.project_id) as total_projects from employees e
left join employee_projects ep on e.employee_id = ep.employee_id
group by e.employee_id, e.first_name, e.last_name;

--  RIGHT JOIN
select concat(e.first_name, " ", e.last_name) as "Full Name", d.department_name from employees e
right join departments d on e.department_id = d.department_id;

-- FULL JOIN
select concat(e.first_name, " ", e.last_name) as "Full Name", d.department_name from employees e
left join departments d on e.department_id = d.department_id
union
select concat(e.first_name, " ", e.last_name) as "Full Name", d.department_name from employees e
right join departments d on e.department_id = d.department_id;
