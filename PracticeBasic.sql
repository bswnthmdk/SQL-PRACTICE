use mydb;
create table employees (
    employee_id int primary key auto_increment,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    hire_date date default (current_date()),
    email varchar(100) unique,
    phone_number varchar(100) unique,
    salary decimal(10,2) check (salary > 0.0),
    employment_status enum('active', 'on leave', 'terminated') default 'active',
    created_at timestamp default current_timestamp,
    updated_at timestamp default current_timestamp on update current_timestamp
);
insert into employees (first_name, last_name, email, phone_number, salary, employment_status, hire_date)
values
('Rahul', 'Sharma', 'rahul.sharma@example.com', '9876543210', 55000.00, 'active', '2023-12-25'),
('Anita', 'Verma', 'anita.verma@example.com', '9123456780', 62000.00, 'on leave', default),
('Vikas', 'Singh', 'vikas.singh@example.com', '9988776655', 48000.00, 'active', default),
('Neha', 'Gupta', 'neha.gupta@example.com', '9090909090', 70000.00, 'terminated', '2024-01-22');

select * from employees;

create table departments (
    department_id int primary key auto_increment,
    department_name varchar(100) not null,
    location varchar(100),
    created_at timestamp default current_timestamp,
    updated_at timestamp default current_timestamp on update current_timestamp
);
insert into departments (department_name, location)
values
('engineering', 'bangalore'),
('human resources', 'mumbai'),
('finance', 'delhi'),
('marketing', 'kolkata');

alter table departments
modify column manager_name varchar(100) default 'not assigned';

select * from departments;
alter table employees
add department_id int;
alter table employees
add constraint fk_department
foreign key (department_id)
references departments(department_id);

insert into employees (first_name, last_name, department_id, salary)
values ('rahul', 'sharma', 1, 50000);
select database();
show databases;