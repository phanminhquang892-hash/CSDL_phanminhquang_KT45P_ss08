create database thuchanh;
use thuchanh;

create table Department (
    dept_id int auto_increment primary key not null,
    dept_name varchar(100) not null,
    location varchar(100)
);

create table Employee (
    emp_id int auto_increment primary key not null,
    emp_name varchar(100) not null,
    gender int default 1,
    birth_date date ,
    salary decimal(10,2),
    dept_id int not null,
    foreign key (dept_id) references Department(dept_id)
        on update cascade
);


create table Project (
    project_id int auto_increment primary key not null,
    project_name varchar(150) not null,
    emp_id int not null,
    start_date date default (current_date),
    end_date date,
    foreign key (emp_id) references Employee(emp_id)
);

-- Câu 2: Thay đổi cấu trúc bảng

-- thêm cột email
alter table Employee
add email varchar(100) unique;

-- sửa kiểu dữ liệu
alter table Project
modify project_name varchar(200);

-- thêm rằng buộc
alter table Project
add constraint chk_date
check (end_date >= start_date);

-- Câu 3: Thao tác dữ liệu 

insert into Department (dept_id, dept_name, location) 
values
	(1, 'IT', 'Ha Noi'),
	(2, 'HR', 'HCM'),
	(3, 'Marketing', 'Da Nang');


insert into Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email) 
values
	(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
	(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
	(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
	(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');


insert into Project (project_id, project_name, emp_id, start_date, end_date) 
values
	(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
	(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
	(103, 'Marketing Campaign', 4, '2024-03-01', NULL);

-- Cập nhật dữ liệu
update Employee
set salary = salary + 200
where dept_id = 1;

update Project
set end_date = '2024-12-31'
where  end_date is null;

-- Xóa dữ liệu 
delete from Project
where start_date < '2024-02-01';

-- Câu 4:
--  Yêu cầu 1 
select emp_name, email,
       case 
           when gender = 1 then 'Nam'
           else 'Nữ'
       end as gender_name
from Employee;

-- Yêu cầu 2
select upper(emp_name) as emp_name_upper,
       timestampdiff(year, birth_date, curdate()) as age
from Employee;

-- yc3
select e.emp_name, e.salary, d.dept_name
from Employee e
inner join Department d
on e.dept_id = d.dept_id;

-- yc4
select *
from Employee
order by salary desc
limit 2;

-- yc5
select dept_id, count(*) as total_emp
from Employee
group by dept_id
having count(*) >= 2;

-- yc6
select *
from Employee
where salary > (
    select avg(salary) from Employee
);

-- yc7
select *
from Employee
where emp_id in (
    select emp_id from Project
);

-- yc8
select *
from Employee e



drop database thuchanh;