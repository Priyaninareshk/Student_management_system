-- ============================================================
-- Student Result Management System (SQL-Based)
-- Tools: MySQL
-- ============================================================

-- ==========================
-- Step 1: Drop old DB if exists
-- ==========================
DROP DATABASE IF EXISTS StudentResultDB;
CREATE DATABASE StudentResultDB;
USE StudentResultDB;

-- ==========================
-- Step 2: Tables
-- ==========================
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    gender ENUM('Male','Female','Other'),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE Marks (
    mark_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks_obtained DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- ==========================
-- Step 3: Departments (Manual)
-- ==========================
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Computer Science'),
(2, 'Electronics'),
(3, 'Mechanical'),
(4, 'Civil'),
(5, 'Information Science');

-- ==========================
-- Step 4: Courses (Manual – 16)
-- ==========================
INSERT INTO Courses (course_id, course_name, dept_id) VALUES
(1, 'Data Structures', 1),
(2, 'Database Systems', 1),
(3, 'Operating Systems', 1),
(4, 'Computer Networks', 1),
(5, 'Digital Electronics', 2),
(6, 'Microprocessors', 2),
(7, 'Analog Circuits', 2),
(8, 'Thermodynamics', 3),
(9, 'Fluid Mechanics', 3),
(10, 'Strength of Materials', 3),
(11, 'Structural Engineering', 4),
(12, 'Surveying', 4),
(13, 'Construction Materials', 4),
(14, 'Machine Learning', 5),
(15, 'Cloud Computing', 5),
(16, 'Data Mining', 5);

-- ==========================
-- Step 5: Students (21 Manual Entries)
-- ==========================
INSERT INTO Students (student_id, student_name, gender, dept_id) VALUES
(1, 'Rahul Sharma', 'Male', 1),
(2, 'Ananya Singh', 'Female', 1),
(3, 'Arjun Mehta', 'Male', 1),
(4, 'Sneha Reddy', 'Female', 2),
(5, 'Vikram Rao', 'Male', 2),
(6, 'Priya Nair', 'Female', 2),
(7, 'Karthik Iyer', 'Male', 3),
(8, 'Riya Patel', 'Female', 3),
(9, 'Mohit Gupta', 'Male', 3),
(10, 'Aisha Khan', 'Female', 4),
(11, 'Rohan Das', 'Male', 4),
(12, 'Neha Verma', 'Female', 4),
(13, 'Suresh Babu', 'Male', 5),
(14, 'Divya Menon', 'Female', 5),
(15, 'Amit Yadav', 'Male', 5),
(16, 'Harshita Jain', 'Female', 1),
(17, 'Manoj Kumar', 'Male', 2),
(18, 'Pooja Desai', 'Female', 3),
(19, 'Sahil Kapoor', 'Male', 4),
(20, 'Meera Pillai', 'Female', 5),
(21, 'Aditya Joshi', 'Male', 1);

-- ==========================
-- Step 6: Auto-generate 80 more students
-- ==========================
INSERT INTO Students (student_name, gender, dept_id)
SELECT
    CONCAT('Student_', n),
    ELT(FLOOR(1 + (RAND() * 3)), 'Male','Female','Other'),
    ELT(FLOOR(1 + (RAND() * 5)), 1,2,3,4,5)
FROM (
    SELECT @row := @row + 1 AS n
    FROM information_schema.tables, (SELECT @row := 21) r
    LIMIT 80
) t;

-- ==========================
-- Step 7: Marks (100 Manual Entries for 21 Manual Students)
-- ==========================
INSERT INTO Marks (student_id, course_id, marks_obtained) VALUES
(1, 1, 85), (1, 2, 78), (1, 3, 90),
(2, 1, 88), (2, 2, 92), (2, 4, 81),
(3, 3, 74), (3, 4, 69), (3, 2, 80),
(4, 5, 91), (4, 6, 87), (4, 7, 77),
(5, 5, 66), (5, 6, 72), (5, 7, 85),
(6, 5, 79), (6, 7, 83), (6, 6, 88),
(7, 8, 68), (7, 9, 74), (7, 10, 80),
(8, 8, 90), (8, 9, 85), (8, 10, 95),
(9, 8, 72), (9, 9, 64), (9, 10, 70),
(10, 11, 81), (10, 12, 77), (10, 13, 84),
(11, 11, 65), (11, 12, 73), (11, 13, 78),
(12, 11, 92), (12, 12, 88), (12, 13, 90),
(13, 14, 84), (13, 15, 79), (13, 16, 87),
(14, 14, 92), (14, 15, 85), (14, 16, 88),
(15, 14, 76), (15, 15, 81), (15, 16, 80),
(16, 1, 89), (16, 2, 90), (16, 3, 93),
(17, 5, 72), (17, 6, 74), (17, 7, 70),
(18, 8, 81), (18, 9, 76), (18, 10, 88),
(19, 11, 85), (19, 12, 78), (19, 13, 82),
(20, 14, 91), (20, 15, 86), (20, 16, 89),
(21, 1, 93), (21, 2, 95), (21, 4, 92);

-- ==========================
-- Step 8: Auto-generate marks for remaining students
-- ==========================
INSERT INTO Marks (student_id, course_id, marks_obtained)
SELECT s.student_id, c.course_id, ROUND(RAND() * 40 + 60, 2)
FROM Students s
JOIN Courses c ON s.dept_id = c.dept_id
WHERE s.student_id > 21;

-- ==========================
-- Step 9: Verification & Reports
-- ==========================

-- 1️⃣ Total Students
SELECT COUNT(*) AS total_students FROM Students;

-- 2️⃣ Total Marks Entries
SELECT COUNT(*) AS total_marks FROM Marks;

-- 3️⃣ Department-wise Student Count
SELECT d.dept_name, COUNT(s.student_id) AS total_students
FROM Students s
JOIN Departments d ON s.dept_id = d.dept_id
GROUP BY d.dept_name;

-- 4️⃣ Sample Student Marks
SELECT s.student_name, c.course_name, m.marks_obtained
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Courses c ON m.course_id = c.course_id
LIMIT 20;

-- 5️⃣ All Students with Departments
SELECT s.student_id, s.student_name, s.gender, d.dept_name
FROM Students s
JOIN Departments d ON s.dept_id = d.dept_id
ORDER BY s.student_id;

-- 6️⃣ Marks with Course Names
SELECT s.student_name, d.dept_name, c.course_name, m.marks_obtained
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Courses c ON m.course_id = c.course_id
JOIN Departments d ON s.dept_id = d.dept_id
ORDER BY s.student_id;

-- 7️⃣ GPA per Student
SELECT s.student_id, s.student_name,
       ROUND(AVG(m.marks_obtained) / 10.0, 2) AS GPA
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
GROUP BY s.student_id
ORDER BY GPA DESC;

-- 8️⃣ Rank Students by GPA within Department
SELECT d.dept_name, s.student_name,
       RANK() OVER (PARTITION BY d.dept_id ORDER BY SUM(m.marks_obtained) DESC) AS dept_rank
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
JOIN Departments d ON s.dept_id = d.dept_id
GROUP BY d.dept_id, s.student_id, s.student_name
ORDER BY d.dept_name, dept_rank;

-- 9️⃣ Department Average Performance
SELECT d.dept_name, ROUND(AVG(m.marks_obtained), 2) AS avg_marks
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Departments d ON s.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY avg_marks DESC;

-- 🔟 Top 5 Students Overall
SELECT s.student_name, d.dept_name,
       ROUND(SUM(m.marks_obtained) / COUNT(m.course_id), 2) AS avg_marks
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Departments d ON s.dept_id = d.dept_id
GROUP BY s.student_id
ORDER BY avg_marks DESC
LIMIT 5;
