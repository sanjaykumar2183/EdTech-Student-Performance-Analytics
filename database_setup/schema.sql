
-- =========================================================
-- EdTech Student Performance & Learning Analytics
-- Database schema: 5 base tables and 16 constraints
-- =========================================================

-- 1. STUDENTS
CREATE TABLE students (
    student_id VARCHAR PRIMARY KEY,
    student_name VARCHAR NOT NULL,
    batch VARCHAR,
    stream VARCHAR,
    city VARCHAR,
    scholarship_pct NUMERIC,
    enrollment_date DATE,
    dropout_status VARCHAR,
    dropout_week INTEGER
);

-- 2. MOCK TESTS
CREATE TABLE mock_tests (
    test_id VARCHAR PRIMARY KEY,
    test_date DATE NOT NULL,
    test_name VARCHAR,
    max_total_score INTEGER
);

-- 3. TEST RESULTS
CREATE TABLE test_results (
    student_id VARCHAR NOT NULL,
    test_id VARCHAR NOT NULL,
    math_score INTEGER,
    physics_score INTEGER,
    chem_score INTEGER,
    total_score INTEGER,
    time_spent_mins INTEGER,
    rank INTEGER,

    CONSTRAINT test_results_pkey
        PRIMARY KEY (student_id, test_id),

    CONSTRAINT test_results_student_id_fkey
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT test_results_test_id_fkey
        FOREIGN KEY (test_id)
        REFERENCES mock_tests(test_id),

    CONSTRAINT test_results_math_score_check
        CHECK (math_score >= 0 AND math_score <= 100),

    CONSTRAINT test_results_physics_score_check
        CHECK (physics_score >= 0 AND physics_score <= 100),

    CONSTRAINT test_results_chem_score_check
        CHECK (chem_score >= 0 AND chem_score <= 100)
);

-- 4. ATTENDANCE
CREATE TABLE attendance (
    student_id VARCHAR NOT NULL,
    week_start DATE NOT NULL,
    classes_attended INTEGER,
    classes_held INTEGER,
    attendance_pct NUMERIC,

    CONSTRAINT attendance_pkey
        PRIMARY KEY (student_id, week_start),

    CONSTRAINT attendance_student_id_fkey
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT attendance_check
        CHECK (classes_held >= classes_attended),

    CONSTRAINT attendance_classes_attended_check
        CHECK (classes_attended >= 0)
);

-- 5. TOPIC RESULTS
CREATE TABLE topic_results (
    student_id VARCHAR NOT NULL,
    test_id VARCHAR NOT NULL,
    subject VARCHAR NOT NULL,
    topic VARCHAR NOT NULL,
    marks_obtained INTEGER,
    max_marks INTEGER,

    CONSTRAINT topic_results_pkey
        PRIMARY KEY (student_id, test_id, subject, topic),

    CONSTRAINT topic_results_student_id_fkey
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT topic_results_test_id_fkey
        FOREIGN KEY (test_id)
        REFERENCES mock_tests(test_id),

    CONSTRAINT topic_results_check
        CHECK (marks_obtained >= 0 AND marks_obtained <= max_marks)
);
