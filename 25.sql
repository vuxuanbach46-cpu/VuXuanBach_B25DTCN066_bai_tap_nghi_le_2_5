use ss2 ;

DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Instructors;

CREATE TABLE Instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    instructor_name VARCHAR(100) NOT NULL
);

CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);

CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    instructor_id INT,
    price DECIMAL(10,2),
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Instructors (instructor_name) VALUES
('Nguyen Van GV1'),
('Tran Thi GV2'),
('Le Van GV3');

INSERT INTO Students (student_name) VALUES
('Nguyen A'),
('Tran B'),
('Le C'),
('Pham D'),
('Hoang E');

INSERT INTO Courses (course_name, instructor_id, price) VALUES
('SQL', 1, 100),
('Java', 1, 120),
('Python', 2, 150),
('Web', 2, 130),
('AI', 3, 200);

INSERT INTO Enrollments (student_id, course_id, semester, score) VALUES
(1,1,'2025A',8),
(1,2,'2025A',7),
(1,3,'2025A',4),

(2,1,'2025A',6),
(2,2,'2025A',5),
(2,3,'2025A',3),

(3,1,'2025A',9),
(3,4,'2025A',6),

(4,2,'2025A',4),
(4,3,'2025A',3),

(5,5,'2025A',9);

SELECT 
    i.instructor_name,
    COUNT(c.course_id) AS total_courses
FROM Instructors i
LEFT JOIN Courses c 
	ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_name;

SELECT 
    c.course_name,
    COUNT(e.enrollment_id) * c.price AS revenue
FROM Courses c
LEFT JOIN Enrollments e 
	ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name, c.price;

SELECT 
    s.student_name,
    COUNT(e.course_id) AS total_courses
FROM Students s
JOIN Enrollments e 
	ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name, e.semester
HAVING COUNT(e.course_id) >= 3;

SELECT 
    c.course_name,
    AVG(e.score) AS avg_score
FROM Courses c
JOIN Enrollments e 
	ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.score) < 5;