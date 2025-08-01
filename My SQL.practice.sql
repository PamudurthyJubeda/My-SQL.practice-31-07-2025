create database sample;
use sample;

create table student(regno int primary key,full_name varchar(255),email varchar(255) unique key,phonenumber long);
insert into student(regno,full_name,email,phonenumber) values(1001,"Jubeda","jubedaatp2004@gmail.com",7981208156);
insert into student(regno,full_name,email,phonenumber) values(1002,"Parveen","parveen@gmail.com",9182884511),
(1003,"Muneer","muneer@gmail.com",8639077692),
(1004,"Kushida","kushida@gmail.com",7780503144),
(1005,"Ayesha","ayesha@gmail.com",6305336861),
(1006,"Mahesh","rebalmahesh@gmail.com",8309698905);
insert into student(regno,full_name,email,phonenumber) values(1007,"moni","moni@gmail.com",9876543276);
alter table student rename column full_name to fullname;
select * from student;
select fullname as student_nameemployeetableemployeetable from student;
-- 31-07-2025
-- Wildcard Search
-- %
-- find the names which is starting with S
-- Get employee details from employee table whose first name starts with 's'
select first_name from employeetable where first_name like "S%";
-- Get employee details from employee table whose first name contains 'v'
select first_name from employeetable where first_name like "%v%";
-- Get employee details from employee table whose first name ends with 'n'
select first_name from employeetable where first_name like "%n";
-- Get employee details from employee table whose first name ends with 'n' and name contains 4 letters
select first_name from employeetable where first_name like "___n";
--  Get employee details from employee table whose first name starts with 'J' and name contains 4 letters
select first_name from employeetable where first_name like "j___";
-- Get employee details from employee table who’s Salary greater than 60000
select first_name from employeetable where salary > 60000;
-- Get employee details from employee table who’s Salary less than 80000
select first_name from employeetable where salary < 80000;
-- Get employee details from employee table who’s Salary between 50000 and 80000
select first_name from employeetable where salary > 50000 and salary < 80000;
--  Get employee details from employee table whose name is venkatesh and ragavi
select * from employeetable where first_name = "VENKATESH" or first_name = "RAGAVI";
-- Get employee details from employee table whose joining year is “2015”
select * from employeetable where year(joining_date)="2015";
-- Get employee details from employee table whose joining month is “January
select * from employeetable where month(joining_date)="01";
--  Get employee details from employee table who joined before January 1st 2017
select * from employeetable where date(joining_date) < "2017-01-01";
--  Get employee details from employee table who joined after January 31st 2016
select * from employeetable where date(joining_date) >"2016-01-03";
 select e.first_name,i.incentive_amount from employee_details e join Incentive i where e.employee_id = i.employee_ref_id group by e.first_name,i.incentive_amount;
 -- Select first_name, incentive amount from employee and incentives table for those employees who have incentives and incentive amount greater than 3000
 select e.first_name,i.incentive_amount from employee_details e join Incentive i where e.employee_id = i.employee_ref_id and salary>3000 group by e.first_name,i.incentive_amount;
 -- Select first_name, incentive amount from employee and incentives table for all employes even if they didn't get incentives
 select e.first_name,i.incentive_amount from employee_details e join Incentive i where not e.employee_id = i.employee_ref_id group by e.first_name,i.incentive_amount;
 -- Select first_name, incentive amount from employee and incentives table for all employees even if they didn't get incentives and set incentive amount as 0 for those employees who didn't get incentives.
 select e.first_name,ifnull((i.incentive_amount),0)  from employee_details e left join Incentive i on e.employee_id=i.employee_ref_id group by e.first_name,i.incentive_amount;
-- Select first_name, incentive amount from employee and incentives table for all employees who got incentives using left join
 select e.first_name,(i.incentive_amount) from employee_details e left join Incentive i on e.employee_id=i.employee_ref_id group by e.first_name,i.incentive_amount;
--  Select max incentive with respect to employee from employee and incentives table using sub query
select e.first_name,max(i.incentive_amount) from employee_details e join Incentive i where e.employee_id=i.employee_ref_id group by e.first_name;




