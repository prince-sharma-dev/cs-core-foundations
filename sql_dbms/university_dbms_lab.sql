-- Normalized 3NF University DBMS Schema & Analytical Queries

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    dept_id INTEGER NOT NULL,
    grad_year INTEGER NOT NULL,
    cgpa REAL NOT NULL CHECK (cgpa >= 0.0 AND cgpa <= 10.0),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_code TEXT NOT NULL UNIQUE,
    title TEXT NOT NULL,
    credits INTEGER NOT NULL
);

CREATE TABLE enrollments (
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    grade_points REAL NOT NULL,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Seed sample records
INSERT INTO departments (dept_id, dept_name) VALUES
    (1, 'Computer Science & Engineering'),
    (2, 'Artificial Intelligence & Data Science');

INSERT INTO students (student_id, full_name, dept_id, grad_year, cgpa) VALUES
    (101, 'Prince Sharma', 1, 2028, 7.12),
    (102, 'Aarav Verma', 2, 2028, 8.45);

INSERT INTO courses (course_id, course_code, title, credits) VALUES
    (10, 'CS301', 'Operating Systems', 4),
    (11, 'CS302', 'Database Management Systems', 4),
    (12, 'AI401', 'Machine Learning & LLMs', 4);

INSERT INTO enrollments (student_id, course_id, grade_points) VALUES
    (101, 10, 8.0),
    (101, 11, 8.5),
    (101, 12, 9.0),
    (102, 12, 9.0);

-- Query: Average grade points per student with department join
SELECT s.full_name,
       d.dept_name,
       COUNT(e.course_id) AS enrolled_courses,
       ROUND(AVG(e.grade_points), 2) AS avg_grade_points
FROM students s
JOIN departments d ON d.dept_id = s.dept_id
LEFT JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name, d.dept_name
ORDER BY avg_grade_points DESC;
