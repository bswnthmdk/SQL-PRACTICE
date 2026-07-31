use mydb;

create table departments (
    department_id int primary key auto_increment,
    department_name varchar(100) not null,
    location varchar(100),
    manager_name varchar(100) default 'not assigned',
    created_at timestamp default current_timestamp,
    updated_at timestamp default current_timestamp on update current_timestamp
);

create table employees (
    employee_id int primary key auto_increment,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) unique,
    phone_number varchar(20) unique,
    hire_date date default (current_date()),
    salary decimal(10,2) check (salary > 0),
    employment_status enum('active','on leave','terminated') default 'active',
    department_id int not null,
    created_at timestamp default current_timestamp,
    updated_at timestamp default current_timestamp on update current_timestamp,

    constraint fk_department
    foreign key (department_id)
    references departments(department_id)
);

create table projects (
    project_id int primary key auto_increment,
    project_name varchar(100) not null,
    budget decimal(12,2),
    start_date date,
    end_date date
);

create table employee_projects (
    employee_id int,
    project_id int,
    assigned_date date default (current_date()),

    primary key (employee_id, project_id),

    foreign key (employee_id)
    references employees(employee_id),

    foreign key (project_id)
    references projects(project_id)
);