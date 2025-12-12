
CREATE DATABASE UniversityDB;
USE UniversityDB;

CREATE TABLE Faculties (
    FacultyID INT PRIMARY KEY identity,
    FacultyName VARCHAR(100) NOT NULL,
    DeanName VARCHAR(100)
);

CREATE TABLE Students (
    StudentID INT identity PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    FacultyID INT,
    EnrollmentYear INT,
    FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
);

CREATE TABLE Courses (
    CourseID INT identity PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Credits INT,
    FacultyID INT,
    FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
);

CREATE TABLE Grades (
    GradeID INT identity PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    Grade DECIMAL(4,2),
    Semester VARCHAR(20),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Faculties (FacultyName, DeanName) VALUES
('Kompüter Elmləri', 'Dr. Elvin Məmmədov'),
('Riyaziyyat', 'Dr. Aysel Həsənova'),
('Fizika', 'Dr. Vüsal Əliyev'),
('Kimya', 'Dr. Nigar Quliyeva');

INSERT INTO Students (FirstName, LastName, FacultyID, EnrollmentYear) VALUES
('Ali', 'Rəhimov', 1, 2022),
('Leyla', 'Hüseynova', 2, 2021),
('Murad', 'Əhmədov', 3, 2022),
('Sara', 'Quliyeva', 1, 2023),
('Elvin', 'Məmmədli', 4, 2022),
('Nigar', 'Əlizadə', NULL, 2023);


INSERT INTO Courses (CourseName, Credits, FacultyID) VALUES
('Proqramlaşdırma 101', 6, 1),
('Diskret Riyaziyyat', 5, 2),
('Müasir Fizika', 4, 3),
('Ümumi Kimya', 3, 4),
('Verilənlər Bazası', 5, 1);

INSERT INTO Grades (StudentID, CourseID, Grade, Semester) VALUES
(1, 1, 90.50, 'Fall 2022'),
(1, 5, 85.00, 'Spring 2023'),
(2, 2, 78.00, 'Fall 2022'),
(3, 3, 88.00, 'Spring 2023'),
(4, 1, 92.00, 'Fall 2023'),
(5, 4, 79.50, 'Fall 2022'),
(1, 2, 81.00, 'Fall 2022');

SELECT s.FirstName, s.LastName, c.CourseName, g.Grade
FROM Grades g
JOIN Students s ON g.StudentID = s.StudentID
JOIN Courses c ON g.CourseID = c.CourseID
WHERE g.Grade > 80
ORDER BY g.Grade DESC;

SELECT *
FROM Students
WHERE EnrollmentYear = 2022 AND FacultyID = 1;

SELECT s.FirstName AS "Tələbənin adı",
       s.LastName AS "Tələbənin soyadı",
       c.CourseName AS "Fənn adı",
       g.Grade AS "Qiyməti",
       f.FacultyName AS "Fakultə adı"
FROM Grades g
JOIN Students s ON g.StudentID = s.StudentID
JOIN Courses c ON g.CourseID = c.CourseID
JOIN Faculties f ON s.FacultyID = f.FacultyID;

SELECT s.FirstName AS "Tələbənin adı",
       s.LastName AS "Tələbənin soyadı",
       f.FacultyName AS "Fakultə adı",
       c.CourseName AS "Fənn adı",
       g.Grade AS "Qiyməti"
FROM Students s
LEFT JOIN Faculties f ON s.FacultyID = f.FacultyID
LEFT JOIN Grades g ON s.StudentID = g.StudentID
LEFT JOIN Courses c ON g.CourseID = c.CourseID;

SELECT c.CourseName AS "Fənn adı",
       s.FirstName AS "Tələbənin adı",
       s.LastName AS "Tələbənin soyadı",
       g.Grade AS "Qiyməti"
FROM Courses c
LEFT JOIN Grades g ON c.CourseID = g.CourseID
LEFT JOIN Students s ON g.StudentID = s.StudentID
ORDER BY c.CourseName;
