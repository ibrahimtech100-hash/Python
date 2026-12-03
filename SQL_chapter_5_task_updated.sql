use collegedb;

create table students5(
student_id int auto_increment primary key,
student_name varchar(50),
gender varchar(50),
phone varchar(50),
Email varchar(50),
Department_id int,
mentor_id int,
foreign key(Department_id) references Departments(Department_id),
foreign key(mentor_id) references students5(student_id)
); 

INSERT INTO students5(student_id, student_name, gender, phone, email, department_id, mentor_id)
VALUES
(1001,'Suresh','Male','8552233669','suresh@gmail.com',1,NULL),
(1002,'Arun','Male','9123456781','arun@gmail.com',1,1001),
(1003,'Neha','Female','9123456782','neha@gmail.com',2,1001),
(1004,'Priya','Female','9123456783','priya@gmail.com',3,1002),
(1005,'Rahul','Male','9123456784','rahul@gmail.com',2,1002),
(1006,'Kavya','Female','9123456785','kavya@gmail.com',1,1003),
(1007,'Vignesh','Male','9123456786','vignesh@gmail.com',4,1004),
(1008,'Divya','Female','9123456787','divya@gmail.com',5,1005),
(1009,'Rohan','Male','9123456788','rohan@gmail.com',3,1006),
(1010,'Anjali','Female','9123456789','anjali@gmail.com',1,1007); 

select * from students5;

create table Departments3(
Department_id int primary key,
Department_name varchar(50),
Hod_Name varchar(50),
Building varchar(50)
);

INSERT INTO Departments3(Department_id, Department_name, Hod_Name, Building)
VALUES
(1,'Computer Science','Dr. Rajesh','A Block'),
(2,'Mechanical Engineering','Dr. Priya','B Block'),
(3,'Civil Engineering','Dr. Kumar','C Block'),
(4,'Electronics & Communication','Dr. Anitha','D Block'),
(5,'Master of Business Administration','Dr. Suresh','E Block'),
(6,'Artificial Intelligence & Data Science','Dr. Kavitha','F Block'),
(7,'Information Technology','Dr. Mohan','G Block'),
(8,'Electrical & Electronics Engineering','Dr. Ramesh','H Block'),
(9,'Cyber Security','Dr. Deepa','I Block'),
(10,'Data Science','Dr. Arun','J Block'); 

select * from Departments3; 

create table courses(
course_id int primary key,
course_name varchar(50),
department_id int,
credits int,
foreign key(department_id) references Departments(Department_id)
); 

insert into courses(course_id,course_name,department_id,credits)
values
(101,'Java Programming',1,4),
(102,'Python Programming',1,4),
(103,'Database Management System',1,3),
(104,'Thermodynamics',2,4),
(105,'Machine Design',2,4),
(106,'Surveying',3,3),
(107,'Structural Engineering',3,4),
(108,'Digital Electronics',4,4),
(109,'Business Management',5,3),
(110,'Artificial Intelligence',6,4); 

select * from courses; 

create table placements
(application_id int primary key,
student_id int,
company_name varchar(50),
placement_status varchar(50));

insert into placements(application_id,student_id,company_name,placement_status)
values
(1,1001,'TCS','Selected'),
(2,1002,'Infosys','Pending'),
(3,1003,'Wipro','Rejected'),
(4,1004,'Accenture','Selected'),
(5,1005,'Cognizant','Pending'),
(6,1006,'Capgemini','Selected'),
(7,1007,'HCL Technologies','Rejected'),
(8,1008,'Tech Mahindra','Pending'),
(9,1015,'IBM','Selected'),
(10,1020,'Oracle','Pending'); 

select * from placements; 

#INNER JOIN
select s.student_name,d.Department_name
from students5 s inner join Departments3 d
on s.Department_id=d.Department_id; 

#LEFT JOIN 
select s.student_name,d.Department_name
from Departments3 d left join students5 s
on s.Department_id=d.Department_id; 

#Right join
select s.student_name,p.placement_status,p.company_name
from students5 s right join placements p
on s.student_id=p.student_id; 

#FULL OUTER JOIN
select s.student_name,d.Department_name
from students5 s inner join Departments3 d
on s.Department_id=d.Department_id

union

select s.student_name,d.Department_name
from departments3 d right join students5 s
on s.Department_id=d.Department_id; 


#CROSS JOIN
select s.student_name,c.course_name
from students5 s cross join courses c 

#self join

SELECT s.student_name AS Student,
       m.student_name AS Mentor
FROM students5 s
LEFT JOIN students5 m
ON s.mentor_id = m.student_id;
