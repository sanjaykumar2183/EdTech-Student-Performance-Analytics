-- =====================================================
-- TASK 3.1: OVERALL ATTENDANCE ANALYSIS
-- =====================================================

SELECT
    COUNT(DISTINCT student_id) AS total_students,
    SUM(classes_attended) AS total_classes_attended,
    SUM(classes_held) AS total_classes_held,
    ROUND(
        SUM(classes_attended) * 100.0 /
        NULLIF(SUM(classes_held), 0),
        2
    ) AS overall_attendance_percentage
FROM attendance;
-- =====================================================
-- TASK 3.2: ATTENDANCE ANALYSIS BY BATCH
-- =====================================================

SELECT
    s.batch,
    COUNT(DISTINCT s.student_id) AS total_students,
    SUM(a.classes_attended) AS total_classes_attended,
    SUM(a.classes_held) AS total_classes_held,
    ROUND(
        SUM(a.classes_attended) * 100.0 /
        NULLIF(SUM(a.classes_held), 0),
        2
    ) AS attendance_percentage
FROM students s
INNER JOIN attendance a
    ON s.student_id = a.student_id
GROUP BY s.batch
ORDER BY attendance_percentage DESC;
-- =====================================================
-- TASK 3.3: ATTENDANCE ANALYSIS BY STREAM
-- =====================================================

SELECT
    s.stream,
    COUNT(DISTINCT s.student_id) AS total_students,
    SUM(a.classes_attended) AS total_classes_attended,
    SUM(a.classes_held) AS total_classes_held,
    ROUND(
        SUM(a.classes_attended) * 100.0 /
        NULLIF(SUM(a.classes_held), 0),
        2
    ) AS attendance_percentage
FROM students s
INNER JOIN attendance a
    ON s.student_id = a.student_id
GROUP BY s.stream
ORDER BY attendance_percentage DESC;
-- =====================================================
-- TASK 3.4: WEEKLY ATTENDANCE TREND ANALYSIS
-- =====================================================

SELECT
    week_start,
    SUM(classes_attended) AS total_classes_attended,
    SUM(classes_held) AS total_classes_held,
    ROUND(
        SUM(classes_attended) * 100.0 /
        NULLIF(SUM(classes_held), 0),
        2
    ) AS weekly_attendance_percentage,
    COUNT(DISTINCT student_id) AS students_recorded
FROM attendance
GROUP BY week_start
ORDER BY week_start;
-- =====================================================
-- TASK 3.5: LOW ATTENDANCE STUDENT IDENTIFICATION
-- =====================================================

WITH student_attendance AS (
    SELECT
        student_id,
        SUM(classes_attended) AS total_classes_attended,
        SUM(classes_held) AS total_classes_held,
        ROUND(
            SUM(classes_attended) * 100.0 /
            NULLIF(SUM(classes_held), 0),
            2
        ) AS attendance_percentage
    FROM attendance
    GROUP BY student_id
)

SELECT
    s.student_id,
    s.student_name,
    s.batch,
    s.stream,
    sa.total_classes_attended,
    sa.total_classes_held,
    sa.attendance_percentage
FROM student_attendance sa
INNER JOIN students s
    ON sa.student_id = s.student_id
WHERE sa.attendance_percentage < 75
ORDER BY sa.attendance_percentage ASC;
-- =====================================================
-- TASK 3.6: ATTENDANCE AND ACADEMIC PERFORMANCE
-- RELATIONSHIP
-- =====================================================

WITH student_attendance AS (
    SELECT
        student_id,
        SUM(classes_attended) * 100.0 /
        NULLIF(SUM(classes_held), 0) AS attendance_percentage
    FROM attendance
    GROUP BY student_id
),

student_performance AS (
    SELECT
        student_id,
        AVG(total_score) AS average_score
    FROM test_results
    GROUP BY student_id
),

combined_student_data AS (
    SELECT
        sa.student_id,
        sa.attendance_percentage,
        sp.average_score
    FROM student_attendance sa
    INNER JOIN student_performance sp
        ON sa.student_id = sp.student_id
)

SELECT
    COUNT(*) AS students_analyzed,
    ROUND(
        CORR(attendance_percentage, average_score)::NUMERIC,
        3
    ) AS attendance_performance_correlation,
    ROUND(AVG(attendance_percentage), 2)
        AS average_attendance_percentage,
    ROUND(AVG(average_score), 2)
        AS average_performance_score
FROM combined_student_data;
