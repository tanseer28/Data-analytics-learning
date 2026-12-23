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