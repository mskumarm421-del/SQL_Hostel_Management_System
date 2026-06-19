create database HLM; 
use HLM;
CREATE TABLE students(
student_id INT PRIMARY KEY,
Name VARCHAR(100),
dept VARCHAR(50),
room_no VARCHAR(10)
);
create table leave_requests(
leave_id INT PRIMARY KEY,
student_id INT,
from_date DATE,
to_date DATE,
reason TEXT,
leave_status VARCHAR(20),
foreign key (student_id) references students(student_id)
);
INSERT INTO students(student_id,name,dept,room_no) values
(1,'Abinaya','bio_tech','C19'),
(2,'Abitha','ECE','C19'),
(3,'Gunavathi','ECE','C19'),
(4,'harini','bio_tech','C28'),
(5,'pavithra','chemical','C27'),
(6,'susmitha','bio_tech','C20'),
(7,'anbu_selvi','biotech','C18'),
(8,'soumiya','cse','C9'),
(9,'thavamunishwari','cse','C9'),
(10,'rashitha','cse','C9'),
(11,'dhivya','cse','C10'),
(12,'ajitha marrie','cse','C10'),
(13,'dhurgasri','cse','C10'),
(14,'malini','biotech','C12'),
(15,'jestika','chemical','C12'),
(16,'rithika','biotech','C18');
INSERT INTO leave_requests VALUES
(101,1,'2025-04-10','2025-04-12','family function','approved'),
(102,2,'2025-04-15','2025-04-18','festival','approved'),
(103,3,'2025-04-15','2025-05-15','internship','approved'),
(104,4,'2025-04-15','2025-04-17','health_issue','approved'),
(105,5,'2025-04-16','2025-04-19','temple visit','rejected'),
(106,6,'2025-04-20','2025-04-24','goverment holiday','approved'),
(107,7,'2025-04-25','2025-04-28','family issue','approved');
select * from students;
select * from leave_requests;
-- queries
-- Department wise leave_request count
select s.dept, count(l.leave_id) as total_leave
from leave_requests l
join students s ON l.student_id =
 s.student_id
group by s.dept ;
-- rejected leave request with student details
select s.student_id,s.name,s.dept,l.from_date,l.to_date,l.leave_status
from leave_requests l
join students s ON s.student_id = l.student_id 
where l.leave_status = 'rejected';
-- rejected a leave requests for leave_id = 103
update leave_requests 
SET leave_status = 'rejected'
where leave_id = '103';
-- show all leave requests with status
select s.student_id,s.name,s.dept,l.from_date,l.to_date,l.reason,l.leave_status
from leave_requests l
join students s ON s.student_id = l.student_id;