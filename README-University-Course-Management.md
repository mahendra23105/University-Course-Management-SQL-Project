# Final Project — University Course Management System

A relational database project built with **Microsoft SQL Server (T-SQL)** and **SQL Server Management Studio (SSMS)**. It models a university's students, courses, instructors, enrollments, and academic departments, then uses SQL queries to retrieve and analyze information.

## 1. Project objective

The objective is to synthesize practical SQL skills by designing a relational database and writing queries for common university course-management tasks.

The project demonstrates:

- CRUD operations (`INSERT`, `SELECT`, `UPDATE`, `DELETE`)
- Primary keys and foreign-key relationships
- Joins (`INNER JOIN`, `LEFT JOIN`)
- Aggregate functions and subqueries
- Date and string functions
- Window functions and running totals
- Conditional logic using `CASE`

## 2. Technology stack

| Component | Technology |
|---|---|
| Database | Microsoft SQL Server |
| IDE | SQL Server Management Studio (SSMS) |
| Query language | T-SQL |
| Documentation diagrams | Mermaid |
| Visualization options | SSMS results, Excel, Power BI |

## 3. Repository structure

```text
University-Course-Management/
│
├── UniversityCourseManagement.sql
└── README.md
```

## 4. System architecture

The system stores university data in five related tables. SQL queries retrieve and transform this data into result sets for academic reporting.

```mermaid
flowchart TD
    A["University data"] --> B["Microsoft SQL Server"]
    B --> C["Students"]
    B --> D["Courses"]
    B --> E["Instructors"]
    B --> F["Departments"]
    B --> G["Enrollments"]
    C --> H["T-SQL query and analysis layer"]
    D --> H
    E --> H
    F --> H
    G --> H
    H --> I["CRUD and relational joins"]
    H --> J["Aggregations and subqueries"]
    H --> K["Date, string, CASE and window functions"]
    I --> L["Reporting result sets"]
    J --> L
    K --> L
    L --> M["SSMS / Excel / Power BI"]
```

## 5. Database design

### Entity Relationship Diagram (ERD)

```mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSES : offers
    DEPARTMENTS ||--o{ INSTRUCTORS : has
    STUDENTS ||--o{ ENROLLMENTS : makes
    COURSES ||--o{ ENROLLMENTS : receives

    DEPARTMENTS {
        int DepartmentID PK
        varchar DepartmentName
    }

    STUDENTS {
        int StudentID PK
        varchar FirstName
        varchar LastName
        varchar Email
        date BirthDate
        date EnrollmentDate
    }

    COURSES {
        int CourseID PK
        varchar CourseName
        int DepartmentID FK
        int Credits
    }

    INSTRUCTORS {
        int InstructorID PK
        varchar FirstName
        varchar LastName
        varchar Email
        int DepartmentID FK
        decimal Salary
    }

    ENROLLMENTS {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```

### Table descriptions

| Table | Primary key | Purpose |
|---|---|---|
| Students | StudentID | Stores student personal and enrollment information |
| Courses | CourseID | Stores course name, department and credit details |
| Instructors | InstructorID | Stores instructor details and salary |
| Enrollments | EnrollmentID | Connects students with courses and stores enrollment dates |
| Departments | DepartmentID | Stores academic department information |

### Relationships

- One department can offer multiple courses.
- One department can have multiple instructors.
- One student can have multiple enrollments.
- One course can have multiple enrollments.
- `Enrollments` is the linking table between `Students` and `Courses`.

## 6. Query solutions — all 16 assignment tasks

All executable SQL answers are provided in `UniversityCourseManagement.sql`.

| No. | Assignment task | SQL concepts |
|---:|---|---|
| 1 | Perform CRUD operations on all tables | `INSERT`, `SELECT`, `UPDATE`, `DELETE` |
| 2 | Retrieve students enrolled after 2022 | `WHERE`, date filter |
| 3 | Retrieve up to 5 Mathematics department courses | `TOP`, `JOIN`, `WHERE` |
| 4 | Count students per course where count is above 5 | `COUNT`, `GROUP BY`, `HAVING` |
| 5 | Find students enrolled in both named courses | `JOIN`, `GROUP BY`, `HAVING` |
| 6 | Find students not enrolled in either named course | `NOT EXISTS`, subquery |
| 7 | Calculate average course credits | `AVG` |
| 8 | Find maximum instructor salary in Computer Science | `MAX`, `JOIN` |
| 9 | Count students enrolled in each department | `LEFT JOIN`, `COUNT DISTINCT` |
| 10 | Retrieve students with their corresponding courses | `INNER JOIN` |
| 11 | Retrieve all students and corresponding courses, if any | `LEFT JOIN` |
| 12 | Find students in courses with more than 10 students | Nested subquery |
| 13 | Extract enrollment year | `YEAR` |
| 14 | Concatenate instructor first and last names | `CONCAT` |
| 15 | Calculate running enrollment total | `COUNT() OVER` |
| 16 | Classify students as Senior or Junior | `CASE`, `DATEADD`, `GETDATE` |

### Important query explanations

**Task 5 — Students enrolled in both courses**

The query groups the matching course enrollments by student and checks that the student has enrolled in two distinct course names. This means the student must be enrolled in both Introduction to SQL and Data Structures.

**Task 6 — Students not enrolled in either course**

`NOT EXISTS` checks that no enrollment exists for that student in either of the two specified courses. Students who have no enrollments are included.

**Task 9 — Students per department**

A department is connected to its courses, and courses are connected to enrollments. `COUNT(DISTINCT StudentID)` avoids counting a student more than once in the same department if that student takes multiple courses there.

**Task 12 — More than 10 students**

The nested subquery finds course IDs with more than 10 distinct enrolled students, then retrieves the students enrolled in those courses. The supplied demonstration data does not contain a course with more than 10 students, so an empty result is expected unless more data is added.

**Task 15 — Running enrollment total**

The window function orders enrollments by date and ID, then counts rows from the first enrollment through the current row. It produces a cumulative count without collapsing the individual enrollment rows.

**Task 16 — Senior / Junior classification**

The documented assumption is that a student enrolled at least four years before the current date is classified as Senior. Others are classified as Junior. The result changes over time because it uses today's date.

## 7. Assumptions and data notes

The assignment leaves some implementation details open. These assumptions are used in the SQL file:

| Item | Assumption |
|---|---|
| Student enrolled after 2022 | EnrollmentDate on or after `2023-01-01` |
| Maximum 5 courses | `TOP (5)` Mathematics courses |
| Enrolled in both courses | Must be enrolled in both named courses |
| Not enrolled in courses | Not enrolled in either named course |
| Department student count | Count distinct students across that department's courses |
| Senior | EnrollmentDate on or before today's date minus four years |
| Instructor salary | A `Salary` column is added to Instructors because task 8 requires salary but the supplied table fields omit it |

The assignment's original sample rows are included. Additional demonstration rows are added to make the more-than-five condition and the "both courses" condition testable. These extra rows are identified in the SQL script.

The CRUD demonstration uses a transaction and ends with `ROLLBACK`, so temporary test records are removed and the original sample dataset remains unchanged.

## 8. Data visualization

Three additional reporting queries are included at the end of the SQL file. They produce datasets suitable for charts in Excel or Power BI.

### A. Student enrollment by course

The demonstration data contains six enrollments in Introduction to SQL, two in Data Structures, and one in Python Programming.

```mermaid
xychart-beta
    title "Enrollments by course"
    x-axis ["Introduction to SQL", "Data Structures", "Python Programming"]
    y-axis "Enrollments" 0 --> 7
    bar [6, 2, 1]
```

### B. Enrollment distribution

```mermaid
pie showData
    title "Share of course enrollments"
    "Introduction to SQL" : 6
    "Data Structures" : 2
    "Python Programming" : 1
```

### C. Suggested university dashboard

| KPI | What it measures |
|---|---|
| Total Students | Number of student records |
| Total Courses | Number of available courses |
| Total Instructors | Number of instructor records |
| Total Enrollments | Number of enrollment records |
| Average Course Credits | Average credit value across courses |

Suggested visuals:

| Chart | Purpose |
|---|---|
| Bar chart — enrollments by course | Compare course popularity |
| Pie chart — enrollment share | Show each course's share of enrollments |
| Line chart — enrollment by year | Understand enrollment trends |
| Column chart — average credits by department | Compare academic course loads |

The chart values shown above are based on the included demonstration records. The SQL reporting queries calculate the values from the database when executed.

## 9. How to execute the project

1. Open SQL Server Management Studio.
2. Connect to your SQL Server instance.
3. Create or select a practice database.
4. Open `UniversityCourseManagement.sql`.
5. Execute the full script using **F5**.
6. Review the output grids for each query.
7. Run the optional reporting queries to obtain chart-ready results.

> **Warning:** The script drops and recreates the five project tables at the beginning. Use a practice database and do not run it against tables containing data you need to keep.

## 10. Learning outcomes

By completing this project, the student practices:

- Designing a relational database with primary and foreign keys.
- Performing CRUD operations across multiple tables.
- Understanding one-to-many and many-to-many relationships.
- Writing joins and nested subqueries.
- Using aggregate functions to analyze university records.
- Applying date and string functions.
- Using window functions for cumulative calculations.
- Applying conditional business rules with `CASE`.
- Preparing SQL data for visualization and reporting.

## 11. Future enhancements

- Add attendance and examination tables.
- Add course capacity and instructor-to-course assignments.
- Create views for student and course reports.
- Create stored procedures for enrollment management.
- Add indexes and analyze query performance.
- Build an interactive Power BI university dashboard.

## 12. Project information

**Project:** Final Project — University Course Management System  
**Database:** Microsoft SQL Server  
**Environment:** SSMS  
**Focus:** Database design, SQL querying, data analysis and reporting

---

*Created for academic learning and SQL Server practice.*
