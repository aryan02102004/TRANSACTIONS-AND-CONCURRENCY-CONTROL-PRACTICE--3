-- Part B: MVCC Simulation in MySQL Workbench

-- Step 1: Use the same database
USE DeadlockDemo;

-- Step 2: Check current table content
SELECT * FROM StudentEnrollments;

------------------------------------------
-- Step 3: Open Tab 1 (User A) - Read transaction
------------------------------------------
START TRANSACTION;

-- User A reads the enrollment_date of student 1
SELECT student_id, student_name, course_id, enrollment_date
FROM StudentEnrollments
WHERE student_id = 1;

-- KEEP THIS TAB OPEN, do NOT commit yet

------------------------------------------
-- Step 4: Open Tab 2 (User B) - Update transaction
------------------------------------------
START TRANSACTION;

-- User B updates student 1 enrollment_date
UPDATE StudentEnrollments
SET enrollment_date = '2024-10-01'
WHERE student_id = 1;

-- Commit User B changes
COMMIT;

------------------------------------------
-- Step 5: Back to Tab 1 (User A)
------------------------------------------
-- User A still sees the old enrollment_date because of MVCC
SELECT student_id, student_name, course_id, enrollment_date
FROM StudentEnrollments
WHERE student_id = 1;

-- Now commit User A
COMMIT;

------------------------------------------
-- Step 6: Final check of table
------------------------------------------
SELECT * FROM StudentEnrollments;
