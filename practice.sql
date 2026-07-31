-- Total employees and their respective project_name
select count(*) as "Total employees", projects.project_name 
from employee_projects join employees on employee_projects.employee_id = employees.employee_id
join projects on employee_projects.project_id = projects.project_id group by employee_projects.project_id;

-- Show: all employees along with their department details and the projects they are working on
select e.employee_id, e.first_name, e.last_name, d.department_id, d.department_name, p.project_id, p.project_name
from employees e join departments d on e.department_id = d.department_id
join employee_projects ep on ep.employee_id = e.employee_id
join projects p on ep.project_id = p.project_id;

-- Show: employee first name, department name, project name
select e.first_name, e.last_name, d.department_name, p.project_name from employees e 
join departments d on e.department_id = d.department_id
join employee_projects ep on e.employee_id = ep.employee_id
join projects p on ep.project_id = p.project_id;

-- Show: employee full name, department name, project name, salary But only for employees: whose salary > 60000
select concat(e.first_name, " ", e.last_name) as "Full name", e.salary, d.department_name, p.project_name from employees e 
join departments d on e.department_id = d.department_id
join employee_projects ep on e.employee_id = ep.employee_id
join projects p on ep.project_id = p.project_id
where e.salary > 60000;

/* Show: department name, total number of employees working on projects. Requirements: use INNER JOIN, use COUNT(), group properly. 
Important: If one employee works on multiple projects, they may appear multiple times. Use unique employees count. */
select d.department_name, count(distinct e.employee_id) as "Total Employees" from employees e
join departments d on e.department_id = d.department_id
join employee_projects ep on e.employee_id = ep.employee_id
group by d.department_id, d.department_name;
