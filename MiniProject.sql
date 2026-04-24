create database elearning;
use elearning;
CREATE TABLE Student(
student_id int primary key auto_increment,
student_name varchar(255) not null,
dod date not null,
email varchar(255) unique);

 create table Teacher(
 teacher_id int primary key auto_increment,
 teacher_name varchar(255) not null,
email varchar(255) unique);

create table Course(
course_id int primary key auto_increment,
courrse_name varchar(255) not null,
teacher_id int,
foreign key (teacher_id) references Teacher(teacher_id),
course_description text ,
course_session int check(course_session >= 1)
 );


create table Enrollment(
enrollment_id int primary key auto_increment,
student_id int not null,
course_id int not null,
enrollment_date date default(curdate()),
unique(student_id, course_id),
foreign key (student_id) REFERENCES student(student_id),
foreign key (course_id) REFERENCES course(course_id)
);
create table Score(
score_id int primary key auto_increment,
student_id int not null,
course_id int not null,
mid_score decimal(4,2) check(mid_score >= 0 and mid_score <= 10),
final_score decimal(4,2) check(final_score >= 0 and final_score <= 10),
foreign key (student_id) REFERENCES student(student_id),
foreign key (course_id) REFERENCES course(course_id),
unique(student_id, course_id)
 );
 USE elearning;
 INSERT INTO Teacher (teacher_name, email) 
 VALUES 
('Nguyen Van A', 'vana@elearning.edu.vn'),
('Tran Thi B', 'thib@elearning.edu.vn'),
('Le Van C', 'vanc@elearning.edu.vn'),
('Pham Minh D', 'minhd@elearning.edu.vn'),
('Hoang Lan E', 'lane@elearning.edu.vn');
INSERT INTO Student (student_name, dod, email) 
VALUES 
('Nguyen Thanh Nam', '2002-05-15', 'namnt@gmail.com'),
('Le Thu Ha', '2003-10-20', 'halt@gmail.com'),
('Tran Duc Anh', '2002-12-01', 'anhtd@gmail.com'),
('Pham Ngoc Mai', '2004-02-28', 'maipn@gmail.com'),
('Vu Hoang Long', '2001-08-12', 'longvh@gmail.com');
INSERT INTO Course (courrse_name, teacher_id, course_description, course_session) 
VALUES 
('Lap trinh Python', 1, 'Co ban ve ngon ngu Python', 12),
('Co so du lieu SQL', 2, 'Thiet ke va truy van database', 10),
('Web Development', 3, 'HTML, CSS va JavaScript', 15),
('Tri tue nhan tao', 4, 'Introduction to AI and Machine Learning', 20),
('An toan thong tin', 5, 'Bao mat he thong va mang', 12);
INSERT INTO Enrollment (student_id, course_id, enrollment_date) 
VALUES 
(1, 1, '2024-01-10'),
(1, 2, '2024-01-10'),
(2, 2, '2024-01-11'),
(3, 3, '2024-01-12'),
(4, 4, '2024-01-15'),
(5, 5, '2024-01-15'),
(2, 1, '2024-01-16');
-- 1. Cập nhật email cho một sinh viên (ví dụ sinh viên có ID = 1)
UPDATE Student 
SET email = 'nam_moi_2024@gmail.com' 
WHERE student_id = 1;

-- 2. Cập nhật mô tả cho một khóa học (ví dụ khóa 'Lap trinh Python')
SET SQL_SAFE_UPDATES = 0;
UPDATE Course 
SET course_description = 'Khoa hoc Python nang cao voi thu vien Pandas va NumPy' 
WHERE courrse_name = 'Lap trinh Python';

-- 3. Cập nhật điểm cuối kỳ cho một sinh viên cụ thể trong một môn học
UPDATE Score 
SET final_score = 9.5 
WHERE student_id = 2 AND course_id = 2;
-- 1. Xóa kết quả học tập tương ứng trước (ví dụ xóa điểm của SV 5 tại khóa 5)
DELETE FROM Score 
WHERE student_id = 5 AND course_id = 5;

-- 2. Xóa lượt đăng ký học không hợp lệ
DELETE FROM Enrollment 
WHERE student_id = 5 AND course_id = 5;
-- 1. Lấy danh sách tất cả sinh viên
SELECT * FROM Student;

-- 2. Lấy danh sách giảng viên
SELECT * FROM Teacher;

-- 3. Lấy danh sách các khóa học
SELECT * FROM Course;

-- 4. Lấy thông tin các lượt đăng ký khóa học
-- (Dùng JOIN để xem tên SV và tên môn thay vì chỉ thấy ID)
SELECT e.enrollment_id, s.student_name, c.courrse_name, e.enrollment_date
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Course c ON e.course_id = c.course_id;

-- 5. Lấy thông tin các lần đánh giá kết quả
SELECT sc.score_id, s.student_name, c.courrse_name, sc.mid_score, sc.final_score
FROM Score sc
JOIN Student s ON sc.student_id = s.student_id
JOIN Course c ON sc.course_id = c.course_id;