--this comment
/*
multi
line
cpmment
*/
/*
data type is process which tells us which type of data type of data a particuler variable holds
1.int---stores numerical value
2. char--stores textual data
3.varchar---stores textual data
4.boolean---true/false
5.float---point value
6.datatime---stores data time

data  definition language(ddl)is a subset of SQL command used to define,modify and remove the structure od database object
1.create
2.alter--it changes the structure
3.drop it delets full table
4.trunicate it deletes coloums and rows but keeps the structure


 data manipulation language (dml) is a subset of SQL command used to add,read,update and delete the actual data stored inside database tables
1.insert--inserting data in table
2.update
3.delete--it delets an individual row
4.select --it retrives from data
*/
/*
to create database use the statement given below and also you can make it automaticlly
*/



create database ilsdb    --- to create databse manually 
drop database ilsdb     -- to delete database
use ilsdb



create table student          --to create a table 
(
Roll_no int,
name varchar (30),
class varchar(20)
)

select * from student                               --here * means all    and select retrives data 
alter table student 
add address varchar (50)                          --- alter is used to add or remove any column from the table


alter table student                                   --- drop is used to remove any column from the table
drop column address
  


  
create table employe
(
id int,
name varchar(30),
salary int,
deptname varchar(30)

)


select * from employe


insert into employe(id,name,salary,deptname)
values
(4,'Rubhaan',40,'Sales'),
(1,'wasiq',100,'CS'),
(2,'hemu',20,'HR'),
(3,'Zayiem',10,'CS'),

(4,'Rubhaan',40,'Sales')


select * from employe
where salary =100

select * from employe
where salary >=40


select * from employe
where id = 1


select name from employe

select * from employe


update employe
set name ='hanan'
where id = 4





/*
Constraints are rules that are applied to a table
1. Primary key --uniquelt identifies each row in table
2. Not null  -- null values are not allowed
3. unique ---dont allow repeated value
4. Default ---pre defined
5. check ---it checks the condition
6. foreig key --stablish relation between two or more tables
*/


drop table employe

use ilsdb
create table employee
(
id int primary key,
Name varchar(30) not null,
email varchar(40) unique,
adress varchar(50) default 'sxr',
age int check(age>=18)
)


--primary key error
insert into employe(id,name,email,adress,age)
values(1,'wasiq','w@gmail','BLR',41)

--default
insert into employe(id,name,email,age)
values(2,'Ubaid','u@gmail',41)

--unique
insert into employe(id,name,email,age)
values(3,'rubaid','u@gmail',31)


insert into employe(id,name,email,adress)
values(4,'hasiq','h@gmail','BLR')

insert into employe(id,email,adress,age)
values(5,'l@gmail','BLR',41)


insert into employe(id,name,email,adress,age)
values(6,'jasiq','j@gmail',41)

insert into employe(id,name,email,adress,age)
values(8,'wasiq','k@gmail','BLR',11)


insert into employe(id,name)
values(7,'wasiq')
select * from employe
/*
------------------------------------------------------------
PART 2 - added for interview practice
ORDER BY, COUNT, SUM, AVG, GROUP BY, JOIN
------------------------------------------------------------
*/

use ilsdb

-- ORDER BY : sort data (ASC = small to big, DESC = big to small)
select * from employe
order by salary desc

select * from employe
order by name asc

-- COUNT : total number of rows
select count(*) as total_employees
from employe

-- SUM : total of a numeric column
select sum(salary) as total_salary
from employe

-- AVG : average of a numeric column
select avg(salary) as average_salary
from employe

-- MIN and MAX : smallest and biggest value
select min(salary) as lowest_salary, max(salary) as highest_salary
from employe

-- GROUP BY : group rows and calculate per group
-- example: how many employees in each department
select deptname, count(*) as employees_in_dept
from employe
group by deptname

-- example: average salary in each department
select deptname, avg(salary) as avg_salary
from employe
group by deptname

-- HAVING : filter after GROUP BY (WHERE filters before grouping)
select deptname, count(*) as employees_in_dept
from employe
group by deptname
having count(*) > 1

-- DISTINCT : unique values only, no repeats
select distinct deptname
from employe

-- LIKE : search pattern (% means any characters)
select * from employe
where name like 'w%'

-- BETWEEN : value in a range
select * from employe
where salary between 20 and 100

-- IN : match any value from a list
select * from employe
where deptname in ('CS', 'HR')

-- JOIN : combine data from two tables using a common column
create table department
(
dept_id int primary key,
deptname varchar(30),
location varchar(30)
)

insert into department(dept_id, deptname, location)
values
(1, 'CS', 'Srinagar'),
(2, 'HR', 'Srinagar'),
(3, 'Sales', 'Delhi')

-- INNER JOIN : only matching rows from both tables
select e.name, e.salary, e.deptname, d.location
from employe e
inner join department d
on e.deptname = d.deptname

-- LEFT JOIN : all rows from left table, matching from right
select e.name, e.salary, e.deptname, d.location
from employe e
left join department d
on e.deptname = d.deptname


-- ============================================================
-- SQL Part 3: Advanced Practice
-- CASE WHEN, Subquery, CTE, UNION, Window Functions, Date Functions
-- Practice table assumed: employees(id, name, department, salary, joining_date)
--                    sales(id, product, amount, sale_date)
-- ============================================================

-- 1) CASE WHEN: condition ke hisaab se naya result banana
SELECT name, salary,
  CASE
    WHEN salary > 50000 THEN 'High'
    WHEN salary > 30000 THEN 'Medium'
    ELSE 'Low'
  END AS salary_level
FROM employees;

-- 2) Subquery: query ke andar query
-- Average salary se zyada salary wale employees
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 3) CTE: WITH se temporary result, padhne mein asaan
WITH dept_avg AS (
  SELECT department, AVG(salary) AS avg_salary
  FROM employees
  GROUP BY department
)
SELECT * FROM dept_avg
WHERE avg_salary > 40000;

-- 4) UNION: do SELECT ke result jodna
-- UNION duplicate hatata hai, UNION ALL duplicate rakhta hai
SELECT name FROM employees WHERE department = 'Sales'
UNION
SELECT name FROM employees WHERE department = 'HR';

-- 5) Window Functions: har row ke saath ranking, rows merge nahi hoti
SELECT name, department, salary,
  ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS row_num,
  RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

-- Har department mein sabse zyada salary wala
SELECT * FROM (
  SELECT name, department, salary,
    ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS rn
  FROM employees
) t
WHERE rn = 1;

-- 6) Date Functions: monthly sales report
SELECT YEAR(sale_date) AS sale_year,
       MONTH(sale_date) AS sale_month,
       SUM(amount) AS total_sales
FROM sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY sale_year, sale_month;
