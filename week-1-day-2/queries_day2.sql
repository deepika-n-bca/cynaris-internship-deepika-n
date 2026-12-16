
-- ==========================================
-- WEEK 1 DAY 2: MASTERING SQL JOINS
-- ==========================================

-- STEP 1: Create Employees Table

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department_id INT,
    manager_id INT
);

-- STEP 2: Insert Employee Records

INSERT INTO Employees VALUES
(1, 'Rahul', 101, NULL),
(2, 'Priya', 102, 1),
(3, 'Amit', 103, 1),
(4, 'Sneha', 101, 2),
(5, 'Karan', NULL, 2);

-- STEP 3: Create Departments Table

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

-- STEP 4: Insert Department Records

INSERT INTO Departments VALUES
(101, 'HR'),
(102, 'Finance'),
(103, 'IT'),
(104, 'Marketing');

-- ==========================================
-- TASK 1: INNER JOIN
-- Returns only matching records
-- ==========================================

SELECT
    e.employee_id,
    e.employee_name,
    d.department_name
FROM Employees e
INNER JOIN Departments d
ON e.department_id = d.department_id;


-- ==========================================
-- TASK 2: LEFT JOIN
-- Returns all employees and matching departments
-- ==========================================

SELECT
    e.employee_id,
    e.employee_name,
    d.department_name
FROM Employees e
LEFT JOIN Departments d
ON e.department_id = d.department_id;


-- ==========================================
-- TASK 3: RIGHT JOIN
-- Returns all departments and matching employees
-- ==========================================

SELECT
    e.employee_id,
    e.employee_name,
    d.department_name
FROM Employees e
RIGHT JOIN Departments d
ON e.department_id = d.department_id;


-- ==========================================
-- TASK 4: FULL OUTER JOIN
-- Returns matching and non-matching records
-- ==========================================

SELECT
    e.employee_id,
    e.employee_name,
    d.department_name
FROM Employees e
FULL OUTER JOIN Departments d
ON e.department_id = d.department_id;


-- ==========================================
-- TASK 5: FIND AND FIX DUPLICATE ROWS
-- ==========================================

-- Check duplicate department IDs in Employees

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM Employees
GROUP BY department_id;


-- Correct JOIN using unique department IDs

SELECT
    e.employee_name,
    d.department_name
FROM Employees e
INNER JOIN Departments d
ON e.department_id = d.department_id;


-- ==========================================
-- TASK 6: SELF JOIN
-- Find employees and their managers
-- ==========================================

SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM Employees e
LEFT JOIN Employees m
ON e.manager_id = m.employee_id;


-- ==========================================
-- TASK 7: USING TABLE ALIASES
-- ==========================================

SELECT
    e.employee_name AS employee_name,
    d.department_name AS department
FROM Employees AS e
INNER JOIN Departments AS d
ON e.department_id = d.department_id;


-- ==========================================
-- END OF WEEK 1 DAY 2
-- ==========================================
