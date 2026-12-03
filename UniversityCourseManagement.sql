/*
PROJECT: Final Project - University Course Management System
PLATFORM: Microsoft SQL Server / SSMS
NOTE: Run in a practice database. This script drops and recreates its five tables.
*/

-- =========================================================
-- 0. CLEANUP (drop child tables before parent tables)
-- =========================================================
IF OBJECT_ID('dbo.Enrollments', 'U') IS NOT NULL DROP TABLE dbo.Enrollments;
IF OBJECT_ID('dbo.Courses', 'U') IS NOT NULL DROP TABLE dbo.Courses;
IF OBJECT_ID('dbo.Instructors', 'U') IS NOT NULL DROP TABLE dbo.Instructors;
IF OBJECT_ID('dbo.Students', 'U') IS NOT NULL DROP TABLE dbo.Students;
IF OBJECT_ID('dbo.Departments', 'U') IS NOT NULL DROP TABLE dbo.Departments;
GO

-- =========================================================
-- 1. TABLE CREATION
-- =========================================================
CREATE TABLE dbo.Departments
(
    DepartmentID   INT          NOT NULL PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);
GO

CREATE TABLE dbo.Students
(
    StudentID      INT          NOT NULL PRIMARY KEY,
    FirstName      VARCHAR(50)  NOT NULL,
    LastName       VARCHAR(50)  NOT NULL,
    Email          VARCHAR(100) NOT NULL UNIQUE,
    BirthDate      DATE         NOT NULL,
    EnrollmentDate DATE         NOT NULL
);
GO

CREATE TABLE dbo.Courses
(
    CourseID     INT          NOT NULL PRIMARY KEY,
    CourseName   VARCHAR(100) NOT NULL,
    DepartmentID INT          NOT NULL,
    Credits      INT          NOT NULL CHECK (Credits > 0),
    CONSTRAINT FK_Courses_Departments
        FOREIGN KEY (DepartmentID) REFERENCES dbo.Departments(DepartmentID)
);
GO

CREATE TABLE dbo.Instructors
(
    InstructorID INT          NOT NULL PRIMARY KEY,
    FirstName    VARCHAR(50)  NOT NULL,
    LastName     VARCHAR(50)  NOT NULL,
    Email        VARCHAR(100) NOT NULL UNIQUE,
    DepartmentID INT          NOT NULL,
    Salary       DECIMAL(12,2) NOT NULL CHECK (Salary >= 0),
    CONSTRAINT FK_Instructors_Departments
        FOREIGN KEY (DepartmentID) REFERENCES dbo.Departments(DepartmentID)
);
GO

CREATE TABLE dbo.Enrollments
(
    EnrollmentID   INT  NOT NULL PRIMARY KEY,
    StudentID      INT  NOT NULL,
    CourseID       INT  NOT NULL,
    EnrollmentDate DATE NOT NULL,
    CONSTRAINT FK_Enrollments_Students
        FOREIGN KEY (StudentID) REFERENCES dbo.Students(StudentID),
    CONSTRAINT FK_Enrollments_Courses
        FOREIGN KEY (CourseID) REFERENCES dbo.Courses(CourseID),
    CONSTRAINT UQ_Enrollments_Student_Course
        UNIQUE (StudentID, CourseID)
);
GO

-- =========================================================
-- 2. SAMPLE DATA FROM THE ASSIGNMENT
-- =========================================================
INSERT INTO dbo.Departments (DepartmentID, DepartmentName)
VALUES
    (1, 'Computer Science'),
    (2, 'Mathematics');

INSERT INTO dbo.Students
    (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
    (1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
    (2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01');

INSERT INTO dbo.Courses (CourseID, CourseName, DepartmentID, Credits)
VALUES
    (101, 'Introduction to SQL', 1, 3),
    (102, 'Data Structures', 2, 4);

INSERT INTO dbo.Instructors
    (InstructorID, FirstName, LastName, Email, DepartmentID, Salary)
VALUES
    (1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 75000.00),
    (2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 68000.00);

INSERT INTO dbo.Enrollments
    (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
    (1, 1, 101, '2022-08-01'),
    (2, 2, 102, '2021-08-01');
GO

-- =========================================================
-- 3. ADDITIONAL DEMONSTRATION DATA
-- Added so that conditions such as "more than 5 students"
-- and "enrolled in both courses" can be tested.
-- =========================================================
INSERT INTO dbo.Students
    (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
    (3, 'Aarav', 'Patel', 'aarav.patel@email.com', '2002-04-12', '2023-01-10'),
    (4, 'Riya', 'Shah', 'riya.shah@email.com', '2001-09-18', '2023-02-15'),
    (5, 'Kabir', 'Mehta', 'kabir.mehta@email.com', '2000-12-05', '2022-07-20'),
    (6, 'Diya', 'Desai', 'diya.desai@email.com', '2003-03-22', '2024-01-05'),
    (7, 'Arjun', 'Joshi', 'arjun.joshi@email.com', '2001-06-30', '2022-06-12'),
    (8, 'Mira', 'Trivedi', 'mira.trivedi@email.com', '2002-11-11', '2025-01-10');

INSERT INTO dbo.Courses (CourseID, CourseName, DepartmentID, Credits)
VALUES
    (103, 'Python Programming', 2, 3);

INSERT INTO dbo.Enrollments
    (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
    (3, 1, 102, '2022-08-02'),
    (4, 3, 101, '2023-01-12'),
    (5, 4, 101, '2023-02-18'),
    (6, 5, 101, '2022-07-22'),
    (7, 6, 101, '2024-01-08'),
    (8, 7, 101, '2022-06-15'),
    (9, 8, 103, '2025-01-12');
GO

-- =========================================================
-- QUERIES TO PERFORM
-- =========================================================

-- 1. CRUD OPERATIONS ON ALL TABLES
-- The following safe demonstration performs INSERT, SELECT,
-- UPDATE and DELETE for each table inside a transaction.
-- ROLLBACK restores the database to its original sample state.
BEGIN TRANSACTION;

-- DEPARTMENTS: CREATE / READ / UPDATE / DELETE
INSERT INTO dbo.Departments (DepartmentID, DepartmentName)
VALUES (99, 'Temporary Department');
SELECT * FROM dbo.Departments WHERE DepartmentID = 99;
UPDATE dbo.Departments
SET DepartmentName = 'Updated Temporary Department'
WHERE DepartmentID = 99;
SELECT * FROM dbo.Departments WHERE DepartmentID = 99;
DELETE FROM dbo.Departments WHERE DepartmentID = 99;

-- STUDENTS: CREATE / READ / UPDATE / DELETE
INSERT INTO dbo.Students
    (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
    (99, 'Test', 'Student', 'test.student@email.com', '2002-01-01', '2026-01-01');
SELECT * FROM dbo.Students WHERE StudentID = 99;
UPDATE dbo.Students
SET FirstName = 'UpdatedTest'
WHERE StudentID = 99;
SELECT * FROM dbo.Students WHERE StudentID = 99;
DELETE FROM dbo.Students WHERE StudentID = 99;

-- COURSES: CREATE / READ / UPDATE / DELETE
INSERT INTO dbo.Courses (CourseID, CourseName, DepartmentID, Credits)
VALUES (199, 'Temporary Course', 1, 2);
SELECT * FROM dbo.Courses WHERE CourseID = 199;
UPDATE dbo.Courses
SET CourseName = 'Updated Temporary Course'
WHERE CourseID = 199;
SELECT * FROM dbo.Courses WHERE CourseID = 199;
DELETE FROM dbo.Courses WHERE CourseID = 199;

-- INSTRUCTORS: CREATE / READ / UPDATE / DELETE
INSERT INTO dbo.Instructors
    (InstructorID, FirstName, LastName, Email, DepartmentID, Salary)
VALUES
    (99, 'Test', 'Instructor', 'test.instructor@univ.com', 1, 40000);
SELECT * FROM dbo.Instructors WHERE InstructorID = 99;
UPDATE dbo.Instructors
SET Salary = 45000
WHERE InstructorID = 99;
SELECT * FROM dbo.Instructors WHERE InstructorID = 99;
DELETE FROM dbo.Instructors WHERE InstructorID = 99;

-- ENROLLMENTS: CREATE / READ / UPDATE / DELETE
INSERT INTO dbo.Enrollments
    (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
    (99, 8, 102, '2026-02-01');
SELECT * FROM dbo.Enrollments WHERE EnrollmentID = 99;
UPDATE dbo.Enrollments
SET EnrollmentDate = '2026-02-05'
WHERE EnrollmentID = 99;
SELECT * FROM dbo.Enrollments WHERE EnrollmentID = 99;
DELETE FROM dbo.Enrollments WHERE EnrollmentID = 99;

ROLLBACK TRANSACTION;
GO


-- 2. Retrieve students who enrolled after 2022.
-- "After 2022" is interpreted as on/after 1 January 2023.
SELECT
    StudentID,
    FirstName,
    LastName,
    Email,
    EnrollmentDate
FROM dbo.Students
WHERE EnrollmentDate >= '2023-01-01'
ORDER BY EnrollmentDate;


-- 3. Retrieve courses offered by the Mathematics department
-- with a limit of 5 courses.
SELECT TOP (5)
    c.CourseID,
    c.CourseName,
    d.DepartmentName,
    c.Credits
FROM dbo.Courses AS c
INNER JOIN dbo.Departments AS d
    ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
ORDER BY c.CourseID;


-- 4. Count students enrolled in each course, only courses
-- having more than 5 enrolled students.
SELECT
    c.CourseID,
    c.CourseName,
    COUNT(DISTINCT e.StudentID) AS StudentCount
FROM dbo.Courses AS c
INNER JOIN dbo.Enrollments AS e
    ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(DISTINCT e.StudentID) > 5
ORDER BY StudentCount DESC;


-- 5. Find students enrolled in BOTH Introduction to SQL
-- AND Data Structures.
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM dbo.Students AS s
INNER JOIN dbo.Enrollments AS e
    ON s.StudentID = e.StudentID
INNER JOIN dbo.Courses AS c
    ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;


-- 6. Find students who are NOT enrolled in either
-- Introduction to SQL or Data Structures.
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM dbo.Students AS s
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.Enrollments AS e
    INNER JOIN dbo.Courses AS c
        ON e.CourseID = c.CourseID
    WHERE e.StudentID = s.StudentID
      AND c.CourseName IN ('Introduction to SQL', 'Data Structures')
)
ORDER BY s.StudentID;


-- 7. Calculate the average number of credits for all courses.
SELECT
    AVG(CAST(Credits AS DECIMAL(10,2))) AS AverageCredits
FROM dbo.Courses;


-- 8. Find the maximum instructor salary in the Computer Science department.
SELECT
    d.DepartmentName,
    MAX(i.Salary) AS MaximumInstructorSalary
FROM dbo.Instructors AS i
INNER JOIN dbo.Departments AS d
    ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science'
GROUP BY d.DepartmentName;


-- 9. Count the number of students enrolled in each department.
-- A student is counted once per department, even if enrolled
-- in multiple courses belonging to the same department.
SELECT
    d.DepartmentID,
    d.DepartmentName,
    COUNT(DISTINCT e.StudentID) AS StudentCount
FROM dbo.Departments AS d
LEFT JOIN dbo.Courses AS c
    ON d.DepartmentID = c.DepartmentID
LEFT JOIN dbo.Enrollments AS e
    ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY d.DepartmentID;


-- 10. INNER JOIN: retrieve students and their corresponding courses.
SELECT
    s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    c.CourseID,
    c.CourseName,
    e.EnrollmentDate
FROM dbo.Students AS s
INNER JOIN dbo.Enrollments AS e
    ON s.StudentID = e.StudentID
INNER JOIN dbo.Courses AS c
    ON e.CourseID = c.CourseID
ORDER BY s.StudentID, c.CourseID;


-- 11. LEFT JOIN: retrieve all students and their courses, if any.
SELECT
    s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    c.CourseID,
    c.CourseName,
    e.EnrollmentDate
FROM dbo.Students AS s
LEFT JOIN dbo.Enrollments AS e
    ON s.StudentID = e.StudentID
LEFT JOIN dbo.Courses AS c
    ON e.CourseID = c.CourseID
ORDER BY s.StudentID, c.CourseID;


-- 12. Subquery: find students enrolled in courses that have
-- more than 10 students.
-- With the current sample dataset, this may return no rows.
SELECT
    StudentID,
    FirstName,
    LastName
FROM dbo.Students
WHERE StudentID IN
(
    SELECT e.StudentID
    FROM dbo.Enrollments AS e
    WHERE e.CourseID IN
    (
        SELECT CourseID
        FROM dbo.Enrollments
        GROUP BY CourseID
        HAVING COUNT(DISTINCT StudentID) > 10
    )
)
ORDER BY StudentID;


-- 13. Extract the year from student EnrollmentDate.
SELECT
    StudentID,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM dbo.Students
ORDER BY StudentID;


-- 14. Concatenate instructor first and last names.
SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS InstructorFullName
FROM dbo.Instructors
ORDER BY InstructorID;


-- 15. Calculate the running total of students enrolled in courses.
-- The running total is chronological across all course enrollments.
SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    COUNT(*) OVER
    (
        ORDER BY EnrollmentDate, EnrollmentID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningEnrollmentTotal
FROM dbo.Enrollments
ORDER BY EnrollmentDate, EnrollmentID;


-- 16. Classify students as Senior or Junior.
-- Assumption: enrollment date at least four years before today = Senior.
SELECT
    StudentID,
    CONCAT(FirstName, ' ', LastName) AS StudentName,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate <= DATEADD(YEAR, -4, CAST(GETDATE() AS DATE))
            THEN 'Senior'
        ELSE 'Junior'
    END AS StudentLevel
FROM dbo.Students
ORDER BY StudentID;


-- =========================================================
-- OPTIONAL REPORTING QUERIES FOR DATA VISUALIZATION
-- =========================================================

-- A. Number of students enrolled in each course (bar chart).
SELECT
    c.CourseName,
    COUNT(e.EnrollmentID) AS TotalEnrollments
FROM dbo.Courses AS c
LEFT JOIN dbo.Enrollments AS e
    ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
ORDER BY TotalEnrollments DESC;


-- B. Enrollment trend by year (line chart).
SELECT
    YEAR(EnrollmentDate) AS EnrollmentYear,
    COUNT(*) AS TotalEnrollments
FROM dbo.Enrollments
GROUP BY YEAR(EnrollmentDate)
ORDER BY EnrollmentYear;


-- C. Average credits by department (column chart).
SELECT
    d.DepartmentName,
    AVG(CAST(c.Credits AS DECIMAL(10,2))) AS AverageCredits
FROM dbo.Departments AS d
LEFT JOIN dbo.Courses AS c
    ON d.DepartmentID = c.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY d.DepartmentID;
