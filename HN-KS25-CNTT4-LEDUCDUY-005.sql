create database hackathon_005;
use hackathon_005;
#1
create table department (
    dept_id varchar(10) primary key,
    dept_name varchar(50)not null unique,
    location varchar(50) not null,
    manager_name varchar(50) not null
);

create table employee (
    emp_id varchar(10) primary key,
    emp_name varchar(50) not null,
    dob date not null,
    email varchar(50)not null unique,
    phone varchar(15)not null unique,
    dept_id varchar(10) not null,
    foreign key (dept_id) references department(dept_id)
);

create table project (
    project_id varchar(10) primary key,
    project_name varchar(100)not null unique ,
    start_date date not null,
    end_date date not null,
    budget decimal(10, 2) not null check(budget >=0)
);

create table assignment (
    assignment_id int primary key auto_increment,
    emp_id varchar(10) not null,
    project_id varchar(10) not null,
    `role` varchar(50) not null,
    hours_worked int not null check(hour_worked >=0),
    foreign key (emp_id) references employee(emp_id),
    foreign key (project_id) references project(project_id)
);
#2
insert into department (dept_id, dept_name, location, manager_name) values
('D01', 'IT', 'Floor 5', 'Nguyen Van An'),
('D02', 'HR', 'Floor 2', 'Tran Thi Binh'),
('D03', 'Sales', 'Floor 1', 'Le Van Cuong'),
('D04', 'Marketing', 'Floor 3', 'Pham Thi Duong'),
('D05', 'Finance', 'Floor 4', 'Hoang Van Tu');

insert into employee (emp_id, emp_name, dob, email, phone, dept_id) values
('E001', 'Nguyen Van Tuan', '1990-01-01', 'tuan@mail.com', '0901234567', 'D01'),
('E002', 'Tran Thi Lan', '1995-05-05', 'lan@mail.com', '0902345678', 'D02'),
('E003', 'Le Minh Khoi', '1992-10-10', 'khoi@mail.com', '0903456789', 'D01'),
('E004', 'Pham Hoang Nam', '1998-12-12', 'nam@mail.com', '0904567890', 'D03'),
('E005', 'Vu Minh Ha', '1996-07-07', 'ha@mail.com', '0905678901', 'D01');

insert into project (project_id, project_name, start_date, end_date, budget) values
('P001', 'Website Redesign', '2025-01-01', '2025-06-01', 50000.00),
('P002', 'Mobile App Dev', '2025-02-01', '2025-08-01', 80000.00),
('P003', 'HR System', '2025-03-01', '2025-09-01', 30000.00),
('P004', 'Marketing Campaign', '2025-04-01', '2025-05-01', 10000.00),
('P005', 'AI Research', '2025-05-01', '2025-12-31', 100000.00);

insert into assignment (emp_id, project_id, `role`, hours_worked) values
('E001', 'P001', 'Developer', 150),
('E003', 'P001', 'Tester', 100),
('E001', 'P002', 'Tech Lead', 200),
('E005', 'P005', 'Data Scientist', 180),
('E004', 'P004', 'Content Creator', 50);
#3
update department 
set location = 'Floor 10' 
where dept_id = 'D01';
#4
update project 
set budget = budget + (budget * 0.10), end_date = '2026-01-31'
where project_id = 'P005';
#5
delete from assignment 
where hours_worked = 0 or `role` = 'Intern';
#6
select emp_id, emp_name, email 
from employee 
where dept_id = 'D01';
#7
select project_name, start_date, budget 
from project 
where project_name like '%system%';
#8
select project_id, project_name, budget 
from project 
order by budget desc;
#9
select * from employee 
order by dob ASC 
limit 3;
#10
select project_id, project_name 
from project 
limit 3 offset 1;
#11
select a.assignment_id, e.emp_name, p.project_name, a.`role` 
from assignment a 
join employee e on a.emp_id = e.emp_id 
join project p on a.project_id = p.project_id 
where a.hours_worked > 100;
#12
select d.dept_id, d.dept_name, e.emp_name 
from department d 
left join employee e on d.dept_id = e.dept_id;
#13
select p.project_name, sum(a.hours_worked) as total_hours 
from project p 
left join assignment a on p.project_id = a.project_id 
group by p.project_name;
#14
select d.dept_name, count(e.emp_id) as employee_count 
from department d 
join employee e on d.dept_id = e.dept_id 
group by d.dept_name 
having count(e.emp_id) >= 2;
#15
select distinct e.emp_name, e.email 
from employee e 
join assignment a on e.emp_id = a.emp_id 
join project p on a.project_id = p.project_id 
where p.budget > 50000.00;
#16
select e.emp_name, a.`role` 
from employee e 
join department d on e.dept_id = d.dept_id 
join assignment a on e.emp_id = a.emp_id 
join project p on a.project_id = p.project_id 
where d.dept_name = 'IT' and p.project_name = 'Website Redesign';
#17
select e.emp_id, e.emp_name, d.dept_name, p.project_name, a.hours_worked 
from assignment a 
join employee e on a.emp_id = e.emp_id 
join department d on e.dept_id = d.dept_id 
join project p on a.project_id = p.project_id;
