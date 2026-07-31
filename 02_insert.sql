use mydb;

insert into departments (department_name, location)
values
('engineering', 'bangalore'),
('human resources', 'mumbai'),
('finance', 'delhi'),
('marketing', 'kolkata');


insert into employees
(first_name, last_name, email, phone_number, salary, employment_status, hire_date, department_id)
values
('Rahul', 'Sharma', 'rahul.sharma@example.com', '9876543210', 55000.00, 'active', '2023-12-25', 1),
('Anita', 'Verma', 'anita.verma@example.com', '9123456780', 62000.00, 'on leave', default, 2),
('Vikas', 'Singh', 'vikas.singh@example.com', '9988776655', 48000.00, 'active', default, 1),
('Neha', 'Gupta', 'neha.gupta@example.com', '9090909090', 70000.00, 'terminated', '2024-01-22', 3);

insert into employees
(first_name, last_name, email, contact_number, employment_status, hire_date, department_id)
values
('Priya', 'Mehta', 'priya.mehta@example.com', '9876543211', 'on leave', '2019-07-22', 3),
('Amit', 'Roy', 'amit.roy@example.com', '9876543212', 'active', '2022-01-10', 2),
('Neha', 'Kapoor', 'neha.kapoor@example.com', '9876543213', 'terminated', '2018-11-30', 4);

insert into projects
(project_name, budget, start_date, end_date)
values
('Banking App', 500000, '2026-01-01', '2026-12-31'),
('AI Chatbot', 300000, '2026-02-01', '2026-09-30'),
('E-commerce Platform', 800000, '2026-03-01', '2027-01-15');

insert into employee_projects
(employee_id, project_id)
values
(1,1),
(1,2),
(2,2),
(3,1),
(4,3),
(5,2),
(5,3);

insert into departments
(department_name, location)
values
('legal', 'pune');

insert into employees
(first_name, last_name, email, contact_number, salary, employment_status, department_id)
values
('Anuradha', 'Pathak', 'anuradha.pathak@example.com', '9876543215', 72000, 'active', 1);

insert into employees
(first_name, last_name, email, contact_number, salary, employment_status)
values
('Rohit', 'Das', 'rohit.das@example.com', '9876543214', 45000, 'terminated');