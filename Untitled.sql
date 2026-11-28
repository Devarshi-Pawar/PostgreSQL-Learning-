 -- CREATE TABLE 

CREATE TABLE employee(
     employee_id SERIAL PRIMARY KEY,
	 name VARCHAR(100) NOT NULL,
	 role VARCHAR(100),
	 hire_date DATE,
	 salary NUMERIC(10,2)
);


-- SELECT 

SELECT * FROM employee; 


-- INSERT INTO 

INSERT INTO employee (name,role,hire_date,salary)
VALUES
	('DEVA PAWAR','HR','2025-02-20',46859), 
	('AALHAD RAMTEKE','CONSULTANT','2024-07-24',88892),
	('ROHAN EKADE','MANAGER','2021-03-21',93489),
	('SAHIL KHAN','TALENT ACQUISOR','2026-01-26',12436),
	('PRACHI DESHMUKH','CDO','2017-08-13',156392);

SELECT * FROM employee;


-- ALTER TABLE

ALTER TABLE employee
RENAME COLUMN role TO position;

SELECT * FROM employee;


-- TRUNCATE TABLE

TRUNCATE TABLE employee; -- if i am truncate the table and again insert the above data then serial number change and not start from 1.

SELECT * FROM employee;

TRUNCATE TABLE employee RESTART IDENTITY;

SELECT * FROM employee;


-- UPDATE 

UPDATE employee
SET name='DEVA PAWAR',
	position='HR',
	hire_date='2020-08-13',
	salary=132000
WHERE employee_id=1;

SELECT * FROM employee;

SELECT * FROM employee ORDER BY employee_id ASC; 




-- DELETE AND DROP 

CREATE TABLE WORKER(
WORKER_ID INT PRIMARY KEY,
WORKER_NAME VARCHAR(100),
AGE INT,
EXPERIENCE FLOAT
);

SELECT * FROM WORKER;

INSERT INTO WORKER(WORKER_ID,WORKER_NAME,AGE,EXPERIENCE)
VALUES
	('101','john joshep',56,3),
	('102','mia khan',34,5),
	('103','max lootera',45,1),
	('104','jack khanna',48,7),
	('105','tiger raja',39,2);

SELECT * FROM WORKER;

DELETE FROM WORKER 
WHERE AGE=56;

DELETE FROM WORKER 
WHERE WORKER_NAME='mia khan';

SELECT * FROM WORKER;

DROP TABLE WORKER;

SELECT * FROM WORKER;


/* 
-- NUMERIC DATA TYPES

1)Integer = stores whole number    ex:-emp_id,age
2)Serial = auto incrementing integer  ex:-primary key auto increment 
3)Bigint = stores large integers  ex:-population,large count 
4)Numeric(p,s) = store exact number with precision (p) and scale(s). ex:-financial data(salary)
5)Real = store floating point number   ex:-scientific calculation 
6)double = stores double precision floating point number 


example:

create table employee(
emp_id serial primary key,
age integer,
salary numeric(10,2)
);

-- CHARACTER DATA TYPES

1)char(n) = fixed length string of n character  ex: emp codes
2)varchar(n) = variable length string up to n character ex:name,email address
3)text = unlimited length string ex:description 

example:

create table product(
product_id serial primary key,
name varchar(100),
review text
);

-- DATA AND TIME DATA TYPES 

1)date = store date(year-month-day) ex:dob,hire date 
2)time = stores time (hr-min-sec)  ex:appointment time
3)timestamp = store date and time  ex:order timestamp 
4)timestamptz = store date and time with timezone info  ex: global event time
5)interval = store duration of time  ex:duration between events

example :

create table events(
event_id serial primary key,
event_name varchar(100),
event_date timestamp,
duration interval
);

-- BOOLEAN DATA TYPES

1)boolean = stores true,false or nulls  ex:flags,active status

example:

create table users(
user_id serial primary key,
username varchar(100),
is_active boolean
);

-- POSTGRESQL CONSTRAINTS:

1)not null
2)unique 
3)primary key 
4)foreign key
5)check
6)default
7)exclusion 

example:

create table students(
student_id serial primary key,
name varchar(100) not null,
email varchar(50) unique,
age int check(age>=18),
register_date timestamp dafault current_timestamp
);

*/

-- example of constraints 

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INTEGER CHECK (age >= 18),
    reg_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO users (user_id, name, email, age) 
VALUES 
 	(1, 'John Doe', 'john.doe@example.com', 25);

INSERT INTO users (user_id, name, email, age) 
VALUES
	(2, 'John Doe', 'john1.doe@example.com', 19);
		

SELECT * FROM users;



-- UPDATE 

CREATE TABLE IF NOT EXISTS users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    age INT,
    city VARCHAR(50)
);


SELECT * FROM users;

-- Insert 5 sample users into the users table
INSERT INTO users (username, email, age, city) 
VALUES
	('Rajesh', 'rajesh@gmail.com', 25, 'Mumbai'),
	('Priya', 'priya@yahoo.com', 30, 'Delhi'),
	('Ankit', 'ankit@gmail.com', 28, 'Bangalore'),
	('Sneha', 'sneha@hotmail.com', 35, 'Pune'),
	('Vikram', 'vikram@gmail.com', 22, 'Hyderabad');


SELECT username, city FROM users;

UPDATE users 
SET age=28
WHERE username='Rajesh';

SELECT * FROM users;


SELECT * FROM USERS ORDER BY USER_ID ASC;

UPDATE users
SET city='Chennai'
WHERE age>=30;

UPDATE users
SET age=31, city='kolkat1a'
WHERE username='Priya';

UPDATE users
SET age=age+1
WHERE email LIKE '%@gmail.com';

SELECT * FROM users ORDER BY user_id ASC;





-- ALTER COLUMNS AND DATA TYPES


-- TO RENAME THE username COLUMN TO fullname

ALTER TABLE users
RENAME COLUMN username TO fullname;

SELECT * FROM users ORDER BY user_id ASC;


-- TO CHANGE THE AGE COLUMN DATATYPES FROM INT TO SMALLINT 

ALTER TABLE users
ALTER COLUMN age TYPE SMALLINT;

SELECT * FROM users ORDER BY user_id ASC;


-- TO ADD A NOT NULL CONSTRAINT TO CITY COLUMN

ALTER TABLE users
ALTER COLUMN city SET NOT NULL;

SELECT * FROM users ORDER BY user_id ASC;


-- Adding CHECK constraint to age column

ALTER TABLE users
ADD CONSTRAINT age CHECK(age>=18

INSERT INTO users (fullname, email, age, city) 
VALUES
	('Rahul', 'rahul@gmail.com', 17, 'Delhi');

	
SELECT * FROM users ORDER BY user_id ASC;

-- CHANGING THE TABLE NAME FROM users TO customers

ALTER TABLE users
RENAME TO customers;

ALTER TABLE customers
RENAME TO users;




-- PROBLEM OR ASSIGNMENT BASED LEARNING 

-- Drop the table if it already exists
DROP TABLE IF EXISTS employees;

-- Create the employees table
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10, 2) CHECK (salary > 0),
    joining_date DATE NOT NULL,
    age INT CHECK (age >= 18)
);

SELECT * FROM employees;

-- Insert data into employees table
INSERT INTO employees (first_name, last_name, department, salary, joining_date, age) VALUES
('Amit', 'Sharma', 'IT', 60000.00, '2022-05-01', 29),
('Neha', 'Patel', 'HR', 55000.00, '2021-08-15', 32),
('Ravi', 'Kumar', 'Finance', 70000.00, '2020-03-10', 35),
('Anjali', 'Verma', 'IT', 65000.00, '2019-11-22', 28),
('Suresh', 'Reddy', 'Operations', 50000.00, '2023-01-10', 26);

-- Assignment Questions

-- Q1: Retrieve all employees first_name and their departments.

SELECT FIRST_NAME,DEPARTMENT FROM employees;


-- Q2: Update the salary of all employees in the 'IT' department by increasing it by 10%.

UPDATE employees
SET salary=salary + (salary*0.1)
WHERE department='IT';

SELECT * FROM employees ORDER BY employee_id ASC;


-- Q3: Delete all employees who are older than 34 years.

DELETE FROM employees
WHERE age>34;

SELECT * FROM employees ORDER BY employee_id ASC;


-- Q4: Add a new column `email` to the `employees` table.

ALTER TABLE employees
ADD COLUMN email varchar(100);

SELECT * FROM employees ORDER BY employee_id ASC;


-- Q5: Rename the `department` column to `dept_name`.

ALTER TABLE employees
RENAME COLUMN department TO dept_name;

SELECT * FROM employees ORDER BY employee_id ASC;


-- Q6: Retrieve the names of employees who joined after January 1, 2021

SELECT first_name,last_name,joining_date FROM employees 
WHERE joining_date > '2021-01-01';


-- Q7: Change the data type of the `salary` column to `INTEGER`.

ALTER TABLE employees
ALTER COLUMN salary TYPE INTEGER;

SELECT * FROM employees ORDER BY employee_id ASC;


-- Q8: List all employees with their age and salary in descending order of salary.

SELECT first_name,last_name,age,salary FROM employees
ORDER BY salary DESC;


--Q9: Insert a new employee with the following details:('Raj', 'Singh', 'Marketing', 60000, '2023-09-15', 30)

INSERT INTO employees (first_name,last_name,dept_name,salary,joining_date,age)
VALUES
	('Raj','Singh','Marketing',60000,'2023-09-15',30);

SELECT * FROM employees ORDER BY employee_id ASC;


--Q10: Update age of employee +1 to every employee 

UPDATE employees
SET age=age+1;

SELECT * FROM employees ORDER BY employee_id ASC;