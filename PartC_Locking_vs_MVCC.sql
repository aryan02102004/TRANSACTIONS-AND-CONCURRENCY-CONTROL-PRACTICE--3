-- Part C: Locking vs MVCC Simulation in MySQL Workbench

-- Step 1: Use the same database
USE DeadlockDemo;

-- Step 2: Check current table content
SELECT * FROM StudentEnrollments;

------------------------------------------
-- Scenario 1: With SELECT ... FOR UPDATE (Locking)
------------------------------------------
-- Open Tab 1 (Writer)
START TRANSACTION;

-- Lock student 3 for update
SELECT * FROM StudentEnrollments
WHERE student_id = 3
FOR UPDATE;

-- Update enrollment_date for student 3
UPDATE StudentEnrollments
SET enrollment_date = '2024-11-01'
WHERE student_id = 3;

-- KEEP THIS TAB OPEN, do NOT commit yet

-- Open Tab 2 (Reader)
START TRANSACTION;

-- Try to read student 3 normally (this will block if using SELECT ... FOR UPDATE)
SELECT * FROM StudentEnrollments
WHERE student_id = 3;

-- The read in Tab 2 will be blocked until Tab 1 commits

------------------------------------------
-- Commit Tab 1 (Writer)
------------------------------------------
COMMIT;

-- Now Tab 2 can read the updated row
COMMIT;

------------------------------------------
-- Scenario 2: With MVCC (Non-blocking Reads)
------------------------------------------
-- Open Tab 3 (Reader, MVCC)
START TRANSACTION;

-- User reads student 2
SELECT student_id, student_name, course_id, enrollment_date
FROM StudentEnrollments
WHERE student_id = 2;

-- Open Tab 4 (Writer, MVCC)
START TRANSACTION;

-- Update student 2
UPDATE StudentEnrollments
SET enrollment_date = '2024-12-01'
WHERE student_id = 2;

-- Commit writer
COMMIT;

-- Tab 3 (Reader) still sees old value due to MVCC
SELECT student_id, student_name, course_id, enrollment_date
FROM StudentEnrollments
WHERE student_id = 2;

-- Commit reader
COMMIT;

------------------------------------------
-- Step 3: Final check of table
------------------------------------------
SELECT * FROM StudentEnrollments;
