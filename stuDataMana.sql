CREATE DATABASE StudentDB;
USE StudentDB;

-- Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    age INT,
    gender VARCHAR(10),
    course VARCHAR(50)
);

-- Courses Table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50) NOT NULL,
    credits INT
);

-- Marks Table
CREATE TABLE Marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);


-- Insert Students
INSERT INTO Students (name, age, gender, course) VALUES
('Aditya Dhore', 21, 'Male', 'Computer Science'),
('Sneha Patil', 22, 'Female', 'Information Technology'),
('Rohan Kulkarni', 20, 'Male', 'Electronics');

-- Insert Courses
INSERT INTO Courses (course_name, credits) VALUES
('Database Systems', 4),
('Operating Systems', 3),
('Computer Networks', 3);

-- Insert Marks
INSERT INTO Marks (student_id, course_id, marks) VALUES
(1, 1, 85),
(1, 2, 78),
(2, 1, 90),
(2, 3, 88),
(3, 2, 70),
(3, 3, 65);


-- 1. View all students
SELECT * FROM Students;

-- 2. List all courses with credits
SELECT * FROM Courses;

-- 3. Get marks of each student with course name (JOIN example)
SELECT s.name, c.course_name, m.marks
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Courses c ON m.course_id = c.course_id;

-- 4. Find average marks per course
SELECT c.course_name, AVG(m.marks) AS avg_marks
FROM Marks m
JOIN Courses c ON m.course_id = c.course_id
GROUP BY c.course_name;

-- 5. Get top 3 students by average marks
SELECT s.name, AVG(m.marks) AS avg_score
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
GROUP BY s.student_id
ORDER BY avg_score DESC
LIMIT 3;
