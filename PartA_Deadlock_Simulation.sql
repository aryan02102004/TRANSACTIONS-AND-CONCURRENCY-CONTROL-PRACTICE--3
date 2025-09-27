-- Part A: Deadlock Simulation in MySQL Workbench

-- Step 1: Create database and select it
CREATE DATABASE IF NOT EXISTS DeadlockDemo;
USE DeadlockDemo;

-- Step 2: Drop table if it exists
DROP TABLE IF EXISTS StudentEnrollments;

-- Step 3: Create table
CREATE TABLE StudentEnrollments (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course_id VARCHAR(10),
    enrollment_date DATE
);

-- Step 4: Insert sample data
INSERT INTO StudentEnrollments VALUES
(1, 'Ashish', 'CSE101', '2024-07-01'),
(2, 'Priya',  'CSE102', '2024-07-05'),
(3, 'Rahul',  'CSE103', '2024-07-10');

-- Step 5: Check initial table
SELECT * FROM StudentEnrollments;

------------------------------------------
-- Step 6: Open Tab 1 (Session 1)
------------------------------------------
-- Start transaction and lock student 1
START TRANSACTION;

UPDATE StudentEnrollments
SET enrollment_date = '2024-08-20'
WHERE student_id = 1;

-- KEEP THIS TAB OPEN, DO NOT COMMIT

------------------------------------------
-- Step 7: Open Tab 2 (Session 2)
------------------------------------------
-- Start transaction and lock student 2
START TRANSACTION;

UPDATE StudentEnrollments
SET student_name = 'Priya Sharma Updated Again'
WHERE student_id = 2;

-- KEEP THIS TAB OPEN, DO NOT COMMIT

------------------------------------------
-- Step 8: Trigger Deadlock
------------------------------------------
-- Tab 1 tries to update student 2
UPDATE StudentEnrollments
SET student_name = 'Ashish Kumar Deadlock'
WHERE student_id = 2;

-- Tab 2 tries to update student 1
UPDATE StudentEnrollments
SET enrollment_date = '2024-09-20'
WHERE student_id = 1;

-- One tab will automatically rollback with:
-- ERROR 1213 (40001): Deadlock found when trying to get lock

------------------------------------------
-- Step 9: Commit remaining transaction
------------------------------------------
-- In the tab that did NOT fail, run:
COMMIT;

-- Step 10: Check final table
SELECT * FROM StudentEnrollments;
