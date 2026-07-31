use mydb;
show databases; -- displays all databases available in the MySQL server.
select database(); -- returns the current database that MySQL is using for the session.
DESCRIBE employees; -- shows the structure of a table
SHOW CREATE TABLE employees; -- shows the exact SQL query used to create the table.
show table status like "employees";

select * from departments;