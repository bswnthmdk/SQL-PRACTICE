use mydb;

-- add a column
alter table employees
add column bonus decimal(10,2);

-- modify column
alter table employees
modify column phone_number varchar(15);

-- drop column
alter table employees
drop column bonus;

-- rename column
alter table employees
rename column phone_number to contact_number;

-- allow department_id to be NULL
alter table employees
modify department_id int null;

alter table employees auto_increment = 9;