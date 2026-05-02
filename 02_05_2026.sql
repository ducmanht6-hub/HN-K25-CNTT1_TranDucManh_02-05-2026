DROP DATABASE IF EXISTS school_db;

CREATE DATABASE school_db;
USE school_db;

CREATE TABLE Lecturers (
    lecturer_id INT PRIMARY KEY,
    lecturer_name VARCHAR(100)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    lecturer_id INT NULL,
    FOREIGN KEY (lecturer_id) REFERENCES Lecturers(lecturer_id)
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    birth_date DATE
);

CREATE TABLE Scores (
    student_id INT,
    course_id INT,
    exam_score decimal(10,2),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Lecturers VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B');

INSERT INTO Courses VALUES
(101, 'Web Programming', 1),
(102, 'Database Systems', 2),
(103, 'Artificial Intelligence', NULL); 

INSERT INTO Students VALUES
(201, 'Le Van C', '2005-03-15'),
(202, 'Pham Thi D', '2004-07-20'),
(203, 'Hoang Van E', '2005-11-02');

INSERT INTO Scores VALUES
(201, 101, 8.5),
(203, 101, 9.0),
(202, 102, 7.5),
(201, 102, 6.8);

SELECT c.course_id, c.course_name, l.lecturer_name
FROM Courses c
LEFT JOIN Lecturers l ON c.lecturer_id = l.lecturer_id;

SELECT student_id, student_name, birth_date
FROM Students
WHERE YEAR(birth_date) = 2005;

SELECT s.student_name, s.student_id, sc.exam_score
FROM Scores sc
JOIN Students s ON sc.student_id = s.student_id
JOIN Courses c ON sc.course_id = c.course_id
WHERE c.course_name = 'Web Programming'
ORDER BY sc.exam_score DESC;