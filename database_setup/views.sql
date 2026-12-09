
-- =========================================================
-- EdTech Student Performance & Learning Analytics
-- View definitions: 8 views
-- Source: view_definitions_audit.csv
-- =========================================================

-- 1. Attendance summary
CREATE OR REPLACE VIEW attendance_summary AS
SELECT
    student_id,
    COUNT(*) AS weeks_recorded,
    SUM(classes_attended) AS total_classes_attended,
    SUM(classes_held) AS total_classes_held,
    ROUND(
        SUM(classes_attended)::NUMERIC * 100.0 /
        NULLIF(SUM(classes_held), 0)::NUMERIC,
        2
    ) AS attendance_percentage
FROM attendance
GROUP BY student_id;


-- 2. Student attendance summary
CREATE OR REPLACE VIEW student_attendance_summary AS
SELECT
    student_id,
    SUM(classes_attended) AS total_classes_attended,
    SUM(classes_held) AS total_classes_held,
    ROUND(
        SUM(classes_attended)::NUMERIC * 100.0 /
        NULLIF(SUM(classes_held), 0)::NUMERIC,
        2
    ) AS attendance_percentage
FROM attendance
GROUP BY student_id;


-- 3. Student performance summary
CREATE OR REPLACE VIEW student_performance_summary AS
SELECT
    s.student_id,
    s.student_name,
    s.batch,
    s.stream,
    s.city,
    s.dropout_status,
    COUNT(tr.test_id) AS tests_attempted,
    ROUND(AVG(tr.total_score), 2) AS average_score,
    MAX(tr.total_score) AS highest_score,
    MIN(tr.total_score) AS lowest_score,
    ROUND(AVG(tr.time_spent_mins), 2) AS average_time_spent
FROM students s
LEFT JOIN test_results tr
    ON s.student_id = tr.student_id
GROUP BY
    s.student_id,
    s.student_name,
    s.batch,
    s.stream,
    s.city,
    s.dropout_status;


-- 4. Topic performance summary
CREATE OR REPLACE VIEW topic_performance_summary AS
SELECT
    subject,
    topic,
    COUNT(*) AS total_records,
    COUNT(DISTINCT student_id) AS students_assessed,
    SUM(marks_obtained) AS total_marks_obtained,
    SUM(max_marks) AS total_max_marks,
    ROUND(
        SUM(marks_obtained)::NUMERIC * 100.0 /
        NULLIF(SUM(max_marks), 0)::NUMERIC,
        2
    ) AS topic_percentage
FROM topic_results
GROUP BY subject, topic;


-- 5. Mock test trend
CREATE OR REPLACE VIEW vw_mock_test_trend AS
SELECT
    m.test_id,
    m.test_name,
    m.test_date,
    COUNT(tr.student_id) AS students_attempted,
    ROUND(AVG(tr.total_score), 2) AS avg_score,
    MAX(tr.total_score) AS highest_score,
    MIN(tr.total_score) AS lowest_score
FROM mock_tests m
JOIN test_results tr
    ON m.test_id = tr.test_id
GROUP BY
    m.test_id,
    m.test_name,
    m.test_date;


-- 6. Student attendance
CREATE OR REPLACE VIEW vw_student_attendance AS
SELECT
    s.student_id,
    s.student_name,
    s.batch,
    COUNT(a.week_start) AS weeks_recorded,
    SUM(a.classes_attended) AS total_classes_attended,
    SUM(a.classes_held) AS total_classes_held,
    ROUND(
        SUM(a.classes_attended)::NUMERIC * 100.0 /
        NULLIF(SUM(a.classes_held), 0)::NUMERIC,
        2
    ) AS attendance_percentage
FROM students s
LEFT JOIN attendance a
    ON s.student_id = a.student_id
GROUP BY
    s.student_id,
    s.student_name,
    s.batch;


-- 7. Student performance
CREATE OR REPLACE VIEW vw_student_performance AS
SELECT
    s.student_id,
    s.student_name,
    s.batch,
    s.stream,
    COUNT(tr.test_id) AS tests_attempted,
    ROUND(AVG(tr.total_score), 2) AS average_score,
    MAX(tr.total_score) AS highest_score,
    MIN(tr.total_score) AS lowest_score
FROM students s
LEFT JOIN test_results tr
    ON s.student_id = tr.student_id
GROUP BY
    s.student_id,
    s.student_name,
    s.batch,
    s.stream;


-- 8. Combined student learning analytics
-- Create this view last because it depends on views 2 and 3.
CREATE OR REPLACE VIEW student_learning_analytics AS
SELECT
    p.student_id,
    p.student_name,
    p.batch,
    p.stream,
    p.city,
    p.dropout_status,
    p.tests_attempted,
    p.average_score,
    a.total_classes_attended,
    a.total_classes_held,
    a.attendance_percentage
FROM student_performance_summary p
LEFT JOIN student_attendance_summary a
    ON p.student_id = a.student_id;
